{{/*
Expand the name of the chart.
*/}}
{{- define "interop-eks-microservice-chart.name" -}}
{{- .Values.nameOverride | default .Chart.Name  | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Create a default fully qualified app name.
We truncate at 63 chars because some Kubernetes name fields are limited to this (by the DNS naming spec).
If release name contains chart name it will be used as a full name.
*/}}
{{- define "interop-eks-microservice-chart.fullname" -}}
{{- if .Values.fullnameOverride }}
{{- .Values.fullnameOverride | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- $name := .Values.nameOverride |  default .Chart.Name }}
{{- if contains $name .Release.Name }}
{{- .Release.Name | trunc 63 | trimSuffix "-" }}
{{- else }}
{{- printf "%s-%s" .Release.Name $name | trunc 63 | trimSuffix "-" }}
{{- end }}
{{- end }}
{{- end }}

{{/*
Create chart name and version as used by the chart label.
*/}}
{{- define "interop-eks-microservice-chart.chart" -}}
{{- printf "%s-%s" .Chart.Name .Chart.Version | replace "+" "_" | trunc 63 | trimSuffix "-" }}
{{- end }}

{{/*
Common labels
*/}}
{{- define "interop-eks-microservice-chart.labels" -}}
app.kubernetes.io/name: {{ .Values.name }}
helm.sh/chart: {{ include "interop-eks-microservice-chart.chart" . }}
{{ include "interop-eks-microservice-chart.selectorLabels" . }}
{{- if .Values.deployment.image.tag }}
{{- $imageTag := "" }}
{{- $imageTag = ( print .Values.deployment.image.tag | nospace ) }}
app.kubernetes.io/version: {{ $imageTag | quote }}
{{- else if .Values.deployment.image.digest }}
{{- $digestSuffix := "" }}
{{- $digestSuffix = (nospace .Values.deployment.image.digest) }}
app.kubernetes.io/version: {{ $digestSuffix }}
{{- end }}
app.kubernetes.io/managed-by: {{ .Release.Service }}
{{- end }}

{{/*
Selector labels - USED
*/}}
{{- define "interop-eks-microservice-chart.selectorLabels" -}}
app: {{ .Values.name }}
{{- end }}

{{/*
Create the name of the service account to use
*/}}
{{- define "interop-eks-microservice-chart.serviceAccountName" -}}
{{- if .Values.serviceAccount.create }}
{{- .Values.serviceAccount.name |  default (include "interop-eks-microservice-chart.fullname" .) }}
{{- else }}
{{- .Values.serviceAccount.name | default "default" }}
{{- end }}
{{- end }}


{{- define "interop-eks-microservice-chart.check-tpl-value" -}}
  {{- $givenValue := typeIs "string" .value | ternary .value (.value | toYaml) }}
  {{- $givenContext := .context }}
  {{- $givenScope := .scope }}

  {{- $pattern := `{{\.Values[^}]+}}` }}
  {{- $valuesMatches := (regexFindAll $pattern $givenValue -1) }}

  {{- /* For every match check if the rendered template is valid, i.e. not empty/null */}}
  {{- range $index, $match := $valuesMatches }}
    {{- $renderedValue := include "interop-eks-microservice-chart.render-tpl-value" (dict "value" $match "context" $givenContext "scope" $givenScope) }}
    {{- if or (eq $renderedValue nil) (eq $renderedValue "")  }}
      {{ fail (printf "Error: %s must be set and non-empty" $match) }}
    {{- end }}
  {{- end }}
{{- end -}}


{{- define "interop-eks-microservice-chart.render-tpl-value" -}}
  {{- $givenValue := .value }}
  {{- $givenContext := .context }}
  {{- $givenScope := .scope }}
  {{- $renderedValue := "" }}
  {{- if and (ne $givenScope nil) (ne $givenScope "") }}
    {{- $renderedValue = tpl (cat "{{- with $.RelativeScope -}}" $givenValue "{{- end }}") (merge (dict "RelativeScope" $givenScope) $givenContext) }}
  {{- else }}
    {{- $renderedValue = tpl $givenValue $givenContext -}}
  {{- end }}
  {{- $renderedValue -}}
{{- end -}}

{{/*
Renders a value that contains template perhaps with scope if the scope is present.
Usage:
{{ include "interop-eks-microservice-chart.render-template" ( dict "value" .Values.path.to.the.Value "context" $ ) }}
{{ include "interop-eks-microservice-chart.render-template" ( dict "value" .Values.path.to.the.Value "context" $ "scope" $app ) }}
*/}}
{{- define "interop-eks-microservice-chart.render-template" -}}
{{- $value := typeIs "string" .value | ternary .value (.value | toYaml) }}
{{- if and (typeIs "string" $value) (contains "{{" (toJson $value)) }}
  {{- $givenScope := .scope }}
  {{- $givenContext := .context }}
  {{- include "interop-eks-microservice-chart.check-tpl-value" (dict "value" $value "context" $givenContext "scope" $givenScope) -}}
  {{- include "interop-eks-microservice-chart.render-tpl-value" (dict "value" $value "context" $givenContext "scope" $givenScope) -}}
{{- else }}
  {{- $value -}}
{{- end -}}
{{- end -}}

{{/*
Truthy when templates/configmap.yaml renders a ConfigMap.
Source of truth for the backend ConfigMap render condition.
*/}}
{{- define "interop-eks-microservice-chart.hasBackendConfigmap" -}}
{{- if and (ne .Values.techStack "frontend") .Values.configmap -}}
true
{{- end -}}
{{- end -}}

{{/*
Truthy when templates/configmap.frontend.yaml renders a ConfigMap.
Source of truth for the frontend ConfigMap render condition.
*/}}
{{- define "interop-eks-microservice-chart.hasFrontendConfigmap" -}}
{{- if and (eq .Values.techStack "frontend") .Values.frontend (or .Values.frontend.nginx .Values.frontend.additionalAssets) -}}
true
{{- end -}}
{{- end -}}

{{- define "interop-eks-microservice-chart.flywayConfigmapName" -}}
{{- $domain := .Values.deployment.flywayInitContainer.migrationDomain -}}
{{- if hasPrefix "flyway" $domain -}}
{{- printf "%s-%s" .Values.name $domain -}}
{{- else -}}
{{- printf "%s-flyway-%s" .Values.name $domain -}}
{{- end -}}
{{- end -}}

{{- define "interop-eks-microservice-chart.renderManifestField" -}}
{{- $manifest := fromYaml .manifest -}}
{{- if $manifest.Error -}}
{{- fail (printf "An error occured while reading the manifest: %s" $manifest.Error) -}}
{{- end -}}
{{- index $manifest .field | mustToJson -}}
{{- end -}}

{{/*
Generate annotations (in deployment.spec.template.metadata) for each configmap, secret and service account referenced by the deployment.
Usage:
{{ include "interop-eks-microservice-chart.generateRolloutAnnotations" }}
*/}}
{{- define "interop-eks-microservice-chart.generateRolloutAnnotations" -}}

{{- if and .Values.deployment .Values.deployment.enableRolloutAnnotations -}}
{{- if include "interop-eks-microservice-chart.hasFrontendConfigmap" . }}
{{- $configmap := include (print $.Template.BasePath "/configmap.frontend.yaml") . }}
{{ .Values.name }}/configmap.sha256: {{ include "interop-eks-microservice-chart.renderManifestField" (dict "manifest" $configmap "field" "data") | sha256sum | quote }}
{{- else if include "interop-eks-microservice-chart.hasBackendConfigmap" . }}
{{- $configmap := include (print $.Template.BasePath "/configmap.yaml") . }}
{{ .Values.name }}/configmap.sha256: {{ include "interop-eks-microservice-chart.renderManifestField" (dict "manifest" $configmap "field" "data") | sha256sum | quote }}
{{- end }}
{{- $flywayConfigmapName := "" }}
{{- if and .Values.deployment.flywayInitContainer .Values.deployment.flywayInitContainer.migrationDomain }}
{{- $flywayConfigmapName = include "interop-eks-microservice-chart.flywayConfigmapName" . }}
{{- else if and .Values.deployment.flywayInitContainer .Values.deployment.flywayInitContainer.migrationsConfigmap }}
{{- $flywayConfigmapName = .Values.deployment.flywayInitContainer.migrationsConfigmap }}
{{- end }}
{{- $flywayConfigmapRendered := include (print $.Template.BasePath "/configmap.flyway.yaml") . }}
{{- if and $flywayConfigmapName $flywayConfigmapRendered }}
{{ $flywayConfigmapName }}/flywayConfigmap.sha256: {{ include "interop-eks-microservice-chart.renderManifestField" (dict "manifest" $flywayConfigmapRendered "field" "data") | sha256sum | quote }}
{{- end }}
{{- end }}

{{- if and .Values.deployment .Values.deployment.envFromConfigmaps .Values.deployment.enableRolloutAnnotations }}
{{- $processedConfigmaps := dict }}
{{- range $key, $val := .Values.deployment.envFromConfigmaps }}
{{- $renderedAddress := include "interop-eks-microservice-chart.render-template" (dict "value" $val "context" $) }}
{{- $configmapAddress := mustRegexSplit "\\." $renderedAddress 2 }}
{{- $configmapName := index $configmapAddress 0 }}
{{- if and (ne $configmapName $.Values.name) (not (hasKey $processedConfigmaps $configmapName)) }}
{{- if $.Values.enableLookup }}
{{- $configmap := lookup "v1" "ConfigMap" $.Values.namespace $configmapName }}
{{- if $configmap }}
{{ $configmapName }}/configmap.resourceVersion: {{ $configmap.metadata.resourceVersion | quote }}
{{- end }}
{{- else }}
{{ $configmapName }}/configmap.resourceVersion: "LOOKUP_PLACEHOLDER"
{{- end }}
{{- $_ := set $processedConfigmaps $configmapName "" }}
{{- end }}
{{- end }}
{{- end }}

{{- /* Frontend configmap generateRolloutAnnotations */ -}}
{{- if and $.Values.frontend (hasKey $.Values.frontend "env.js") }}
{{- $processedConfigmaps := list }}
{{- range $key, $val := $.Values.frontend }}
{{- if eq $key "env.js" }}
{{- range $json_key, $json_val := $val }}
{{- range $subKey, $subValue := $json_val }}
{{- if eq $subKey "fromConfigmaps" }}
{{- range $fromConfigmapsSubKey, $fromConfigmapsSubValue := $subValue }}
{{- $renderedAddress := include "interop-eks-microservice-chart.render-template" (dict "value" $fromConfigmapsSubValue "context" $) }}
{{- $configmapAddress := mustRegexSplit "\\." $renderedAddress 2 }}
{{- $configmapName := index $configmapAddress 0 }}
{{- if and (ne $configmapName $.Values.name) (not (has $configmapName $processedConfigmaps)) }}
{{- $processedConfigmaps = append $processedConfigmaps $configmapName }}
{{- if $.Values.enableLookup }}
{{- $configMap := (lookup "v1" "ConfigMap" $.Values.namespace $configmapName) }}
{{- if $configMap }}
{{ $configmapName }}/configmap.resourceVersion: {{ $configMap.metadata.resourceVersion | quote }}
{{- end }}
{{- else }}
{{ $configmapName }}/configmap.resourceVersion: "LOOKUP_PLACEHOLDER"
{{- end }}
{{- end }}
{{- end }}
{{- end }}
{{- end }}
{{- end }}
{{- end }}
{{- end }}
{{- end }}

{{- if and .Values.deployment .Values.deployment.flywayInitContainer .Values.deployment.enableRolloutAnnotations }}
{{- $configmapName := "" }}
{{- if .Values.deployment.flywayInitContainer.migrationDomain }}
{{- $configmapName = include "interop-eks-microservice-chart.flywayConfigmapName" . }}
{{- else if .Values.deployment.flywayInitContainer.migrationsConfigmap }}
{{- $configmapName = .Values.deployment.flywayInitContainer.migrationsConfigmap }}
{{- end }}
{{- if and $configmapName (ne $configmapName $.Values.name) }}
{{- if $.Values.enableLookup }}
{{- $configmap := lookup "v1" "ConfigMap" $.Values.namespace $configmapName }}
{{- if $configmap }}
{{ $configmapName }}/flywayConfigmap.resourceVersion: {{ $configmap.metadata.resourceVersion | quote }}
{{- end }}
{{- else }}
{{ $configmapName }}/flywayConfigmap.resourceVersion: "LOOKUP_PLACEHOLDER"
{{- end }}
{{- end }}
{{- end }}

{{- if and .Values.deployment .Values.deployment.envFromSecrets .Values.deployment.enableRolloutAnnotations }}
{{- $processedSecrets := dict }}
{{- range $key, $val := .Values.deployment.envFromSecrets }}
{{- $secretAddress := mustRegexSplit "\\." $val 2 }}
{{- $secretName := index $secretAddress 0 }}
{{- if not (hasKey $processedSecrets $secretName) }}
{{- if $.Values.enableLookup }}
{{- $secret := lookup "v1" "Secret" $.Values.namespace $secretName }}
{{- if $secret }}
{{ $secretName }}/secret.resourceVersion: {{ $secret.metadata.resourceVersion | quote }}
{{- end }}
{{- else }}
{{ $secretName }}/secret.resourceVersion: "LOOKUP_PLACEHOLDER"
{{- end }}
{{- $_ := set $processedSecrets $secretName "" }}
{{- end }}
{{- end }}
{{- end }}

{{- if and .Values.deployment .Values.deployment.flywayInitContainer.envFromSecrets .Values.deployment.enableRolloutAnnotations }}
{{- $processedSecrets := dict }}
{{- range $key, $val := .Values.deployment.flywayInitContainer.envFromSecrets -}}
{{- $renderedVal := include "interop-eks-microservice-chart.render-template" (dict "value" $val "context" $) }}
{{- $secretAddress := mustRegexSplit "\\." $renderedVal 2 }}
{{- $secretName := index $secretAddress 0 }}
{{- if not (hasKey $processedSecrets $secretName) }}
{{- if $.Values.enableLookup }}
{{- $secret := lookup "v1" "Secret" $.Values.namespace $secretName }}
{{- if $secret }}
{{ $secretName }}/flywaySecret.resourceVersion: {{ $secret.metadata.resourceVersion | quote }}
{{- end }}
{{- else }}
{{ $secretName }}/flywaySecret.resourceVersion: "LOOKUP_PLACEHOLDER"
{{- end }}
{{- $_ := set $processedSecrets $secretName "" }}
{{- end }}
{{- end }}
{{- end }}

{{- if and .Values.deployment .Values.deployment.enableRolloutAnnotations .Values.serviceAccount.create .Values.serviceAccount.roleArn }}
{{- $serviceAccount := include (print $.Template.BasePath "/serviceaccount.yaml") . | fromYaml }}
{{- if $serviceAccount.Error }}
{{- fail (printf "Cannot compute ServiceAccount rollout checksum: %s" $serviceAccount.Error) }}
{{- end }}
{{- with index $serviceAccount.metadata.annotations "eks.amazonaws.com/role-arn" }}
{{ $.Values.name }}/serviceAccount.sha256: {{ . | sha256sum | quote }}
{{- end }}
{{- end -}}

{{- if and .Values.deployment .Values.deployment.enableRolloutAnnotations .Values.externalSecrets.app .Values.externalSecrets.app.create }}
{{- $externalSecret := include (print $.Template.BasePath "/externalSecret.yaml") . }}
{{ .Values.name }}/externalSecret.sha256: {{ include "interop-eks-microservice-chart.renderManifestField" (dict "manifest" $externalSecret "field" "spec") | sha256sum | quote }}
{{- end -}}

{{- if and .Values.deployment .Values.deployment.enableRolloutAnnotations .Values.externalSecrets.flywayInitContainer .Values.externalSecrets.flywayInitContainer.create }}
{{- $externalSecret := include (print $.Template.BasePath "/externalSecret.flyway.yaml") . }}
{{ .Values.name }}/externalSecretFlywayInitContainer.sha256: {{ include "interop-eks-microservice-chart.renderManifestField" (dict "manifest" $externalSecret "field" "spec") | sha256sum | quote }}
{{- end -}}

{{- end }}
{{/* End of generateRolloutAnnotations */}}

{{- define "externalsecrets.contractMarker" -}}
{{- $data := .data }}
{{- if $data }}
{{- toJson $data | sha256sum }}
{{- end -}}
{{- end -}}

{{/* Validate a single environment variable name. */}}
{{- define "interop-eks-microservice-chart.validateEnvVarName" -}}
{{- $scope := .scope | default "values" -}}
{{- $path := .path | default "key" -}}
{{- $name := .name | default "" -}}
{{- if not (regexMatch "^[A-Za-z_][A-Za-z0-9_]*$" $name) -}}
{{- fail (printf "Invalid configuration: %s.%s='%s' is not a valid environment variable name. Allowed pattern: ^[A-Za-z_][A-Za-z0-9_]*$" $scope $path $name) -}}
{{- end -}}
{{- end -}}

{{/* Validate all keys of a map used as env var names. */}}
{{- define "interop-eks-microservice-chart.validateEnvVarNamesFromMapKeys" -}}
{{- $scope := .scope | default "values" -}}
{{- $path := .path | default "map" -}}
{{- $entries := .entries | default dict -}}
{{- range $key, $_ := $entries }}
{{- include "interop-eks-microservice-chart.validateEnvVarName" (dict "scope" $scope "path" (printf "%s[%s]" $path $key) "name" $key) -}}
{{- end -}}
{{- end -}}

{{/* Validate ExternalSecret secretKey values used by envFrom. */}}
{{- define "interop-eks-microservice-chart.validateEnvVarNamesFromExternalSecretData" -}}
{{- $scope := .scope | default "externalSecrets" -}}
{{- $path := .path | default "data" -}}
{{- $entries := .entries | default (list) -}}
{{- range $idx, $entry := $entries }}
{{- $secretKey := get $entry "secretKey" | default "" -}}
{{- include "interop-eks-microservice-chart.validateEnvVarName" (dict "scope" $scope "path" (printf "%s[%d].secretKey" $path $idx) "name" $secretKey) -}}
{{- end -}}
{{- end -}}

{{/* Generate frontend configmap dynamic data */}}
{{- define "interop-eks-microservice-chart.generateFrontendConfigmapData" -}}
{{- $givenContext := .context }}
{{- if and $givenContext.Values.frontend (hasKey $givenContext.Values.frontend "env.js") }}
{{- $val := index $givenContext.Values.frontend "env.js" }}
env.js: |-
{{- /* json_key = window.pagopa_env */ -}}
{{- range $json_key, $json_val := $val }}
{{- $windowVar := dict }}
{{- range $subKey, $subValue := $json_val }}
{{- if eq $subKey "fromConfigmaps" }}
{{- /* fromConfigmapsSubKey is a sub key in fromConfigmaps */ -}}
{{- /* fromConfigmapsSubValue is a complex value in the format CONFIGMAP_NAME.CONFIGMAP_KEY */ -}}
{{- range $fromConfigmapsSubKey, $fromConfigmapsSubValue := $subValue }}
{{- if not (hasKey $windowVar $fromConfigmapsSubKey) }}
{{- if $givenContext.Values.enableLookup }}
{{- $renderedAddress := include "interop-eks-microservice-chart.render-template" (dict "value" $fromConfigmapsSubValue "context" $) }}
{{- $configmapAddress := mustRegexSplit "\\." $renderedAddress 2 }}
{{- $configmapName := index $configmapAddress 0 }}
{{- $configmapKey := index $configmapAddress 1 }}
{{- $configMapData := (lookup "v1" "ConfigMap" $givenContext.Values.namespace $configmapName) }}
{{- if not $configMapData }}
{{- fail (printf "Error: ConfigMap %s not found in namespace %s" $configmapName $givenContext.Values.namespace) }}
{{- end }}{{/* if not $configMapData */}}
{{- if hasKey (index $configMapData "data") $configmapKey }}
{{- /* If the configmap key exists, we add it to the windowVar */ -}}
{{- $configMapValue := (index (index $configMapData "data") $configmapKey) }}
{{- $windowVar = merge $windowVar (dict $fromConfigmapsSubKey $configMapValue) }}
{{- else }}
{{ fail (printf "Error: ConfigMap key %s not found in ConfigMap %s, namespace %s" $configmapKey $configmapName $givenContext.Values.namespace) }}
{{- end }}{{/* if hasKey (index $configMapData "data") $configmapKey */}}
{{- else }}
{{- $windowVar = merge $windowVar (dict $fromConfigmapsSubKey "LOOKUP_PLACEHOLDER") }}
{{- end }}{{/* if $givenContext.Values.enableLookup */}}
{{- end }}{{/* if not (hasKey $windowVar $fromConfigmapsSubKey) */}}
{{- end }}{{/* range $fromConfigmapsSubKey, $fromConfigmapsSubValue := $subValue */}}
{{- else }}
{{- if not (hasKey $windowVar $subKey) }}
{{- $renderedVal := include "interop-eks-microservice-chart.render-template" (dict "value" $subValue "context" $givenContext) }}
{{- $windowVar = merge $windowVar (dict $subKey $renderedVal) }}
{{- end }}
{{- end }}
{{- end }}
{{- $json_key | nindent 2 }} = {{- $windowVar | toPrettyJson | nindent 4 }}
{{- end }}
{{- end }}
{{- end }}

{{/* End of generateFrontendConfigmapData */}}


{{/*
  triggers = the list of keda triggers
  context = top-level chart values
*/}}
{{- define "interop-eks-microservice-chart.render-keda-triggers" -}}
{{- $givenTriggers := .triggers -}}
{{- $givenContext := .context -}}
{{- $defaultAuthenticationRef := $givenContext.autoscaling.keda.defaultAuthenticationRef -}}
{{- $out := list -}}
{{- range $givenTriggers -}}
  {{- if .authenticationRef -}}
    {{- $out = append $out (merge . (dict "authenticationRef" .authenticationRef)) -}}
  {{- else if $defaultAuthenticationRef -}}
    {{- $out = append $out (merge . (dict "authenticationRef" $defaultAuthenticationRef)) -}}
  {{- else -}}
    {{- $out = append $out . -}}
  {{- end -}}
{{- end -}}
{{- toYaml $out }}
{{- end -}}

{{/*
Groups ingress rules by host.
Input: .Values.ingress.rules
Output (yaml):
  <host-1>:
    - path: /defined_path_a
      pathType: Prefix
    - path: /defined_path_b
      pathType: Prefix
  <host-2>:
    - path: /defined_path_a
      pathType: Prefix
*/}}
{{- define "interop-eks-microservice-chart.ingress-rules-by-host" -}}
{{- $rules := . | default (list) -}}
{{- $rulesByHost := dict -}}
{{- range $rule := $rules }}
  {{- $host := $rule.host | default "" -}}
  {{- if eq $host "" }}
    {{- fail "Error: ingress.rules[].host must be set and non-empty" -}}
  {{- end }}
  {{- if eq ($rule.path | default "") "" }}
    {{- fail (printf "Error: ingress.rules[].path must be set and non-empty for host %s" $host) -}}
  {{- end }}
  {{- if eq ($rule.pathType | default "") "" }}
    {{- fail (printf "Error: ingress.rules[].pathType must be set and non-empty for host %s" $host) -}}
  {{- end }}
  {{- $entry := dict "path" $rule.path "pathType" $rule.pathType -}}
  {{- $existing := get $rulesByHost $host | default (list) -}}
  {{- $_ := set $rulesByHost $host (append $existing $entry) -}}
{{- end }}
{{- toYaml $rulesByHost -}}
{{- end -}}