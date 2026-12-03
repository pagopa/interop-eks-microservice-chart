
# interop-eks-microservice-chart

![Version: 1.53.0](https://img.shields.io/badge/Version-1.53.0-informational?style=flat-square) ![AppVersion: 1.0.0](https://img.shields.io/badge/AppVersion-1.0.0-informational?style=flat-square)

A Helm chart for PagoPa Interop Microservices

## Values

The following table lists the configurable parameters of the Interop-eks-microservice-chart chart and their default values.

| Key | Type | Default | Description |
|-----|------|---------|-------------|
| argocd.appMonitoring.enable | bool | `false` | Enable the management of monitoring resources using a Job with ArgoCD PostSync hook |
| argocd.appMonitoring.jobNamespace | string | `nil` | Namespace in which the Job with ArgoCD PostSync hook runs |
| argocd.appMonitoring.projectRepositoryRef | string | `"main"` | GitHub branch or tag to checkout |
| argocd.appMonitoring.projectRepositoryURL | string | `nil` | URL of the GitHub repository containing the 'terraform/k8s-monitoring-argocd-application' Terraform state |
| argocd.appMonitoring.serviceAccountName | string | `nil` | Name of the ServiceAccount with the IRSA annotation granting the Job the permission to manage AWS monitoring resources |
| argocd.appMonitoring.tfEnv | string | `nil` | Terraform environment to use for managing monitoring resources |
| argocd.appMonitoring.tfPlanOnly | bool | `false` | Only run `terraform plan` without applying changes |
| argocd.appMonitoring.tfStateBucketKeyPrefix | string | `nil` | Bucket key prefix storing the Terraform state file |
| argocd.appMonitoring.workloadKind | string | `"Deployment"` | Kind of workload to monitor |
| autoscaling.keda | object | `{"cooldownPeriod":null,"create":false,"maxReplicaCount":null,"minReplicaCount":null,"paused":false,"pollingInterval":null,"triggers":null}` | KEDA autoscaling configuration |
| autoscaling.keda.cooldownPeriod | int | `nil` | cooldown period in seconds |
| autoscaling.keda.create | bool | `false` | Enable KEDA autoscaling |
| autoscaling.keda.maxReplicaCount | int | `nil` | maximum replica count |
| autoscaling.keda.minReplicaCount | int | `nil` | minimum replica count |
| autoscaling.keda.paused | bool | `false` | Pause KEDA autoscaling by setting autoscaling.keda.sh/paused annotation on ScaledObject |
| autoscaling.keda.pollingInterval | int | `nil` | metrics polling interval in seconds |
| autoscaling.keda.triggers | list | `nil` | triggers configuration, refer to https://keda.sh/docs/2.17/scalers/ |
| deployment.enableRolloutAnnotations | bool | `false` | Enable annotation generation for referenced configmaps and secrets |
| deployment.env | object | `nil` | List of environment variables for a container, specifying a value directly for each named variable |
| deployment.envFromConfigmaps | object | `{}` | List of environment variables for a container, specifying a key from a Configmap for each named variable (k8s equivalent of envFrom.configMapRef) |
| deployment.envFromFieldRef | object | `{}` | List of pod fields used as values for environment variablesenvironment variables for a container, specifying a key from a Secret for each named variable (k8s equivalent of env.valueFrom.fieldRef.fieldPath) |
| deployment.envFromSecrets | object | `{}` | List of environment variables for a container, specifying a key from a Secret for each named variable (k8s equivalent of envFrom.secretRef) |
| deployment.flywayInitContainer.create | bool | `false` |  |
| deployment.flywayInitContainer.downloadRedshiftDriver | bool | `false` | Enable Flyway to download Redshift jdbc driver |
| deployment.flywayInitContainer.env | object | `{}` | List of environment variables for a container, specifying a value directly for each named variable |
| deployment.flywayInitContainer.envFromConfigmaps | object | `{}` | List of environment variables for a container, specifying a key from a Configmap for each named variable (k8s equivalent of envFrom.configMapRef) |
| deployment.flywayInitContainer.envFromFieldRef | object | `{}` | List of pod fields used as values for environment variablesenvironment variables for a container, specifying a key from a Secret for each named variable (k8s equivalent of env.valueFrom.fieldRef.fieldPath) |
| deployment.flywayInitContainer.envFromSecrets | object | `{}` | List of environment variables for a container, specifying a key from a Secret for each named variable (k8s equivalent of envFrom.secretRef) |
| deployment.flywayInitContainer.executeFlywayMigrate | bool | `true` | execute Flyway migrate command to apply migrations to the database |
| deployment.flywayInitContainer.executeFlywayRepair | bool | `false` | execute Flyway repair command to recompute applied migrations metadata; useful for whitespace changes. |
| deployment.flywayInitContainer.image.digest | string | `nil` | if set, overrides tag with the specified digest |
| deployment.flywayInitContainer.image.imagePullPolicy | string | `nil` | Image pull policy for the init container; if unset, the Kubernetes default applies |
| deployment.flywayInitContainer.image.repositoryName | string | `"flyway/flyway"` | Flyway official image repository name |
| deployment.flywayInitContainer.image.repositoryPrefix | string | `"docker.io"` | Flyway official image registry prefix |
| deployment.flywayInitContainer.image.tag | string | `"8.2.3"` | Flyway image tag; ignored when digest is set |
| deployment.flywayInitContainer.migrationDomain | string | `nil` | Domain key used to select migrations from root migrations map |
| deployment.flywayInitContainer.migrationPaths | string | `nil` | List of comma separated paths to migration files or directories containing migration files (e.g. "/migrations/a_directory,v1_migration.sql,/migrations/b_directory") |
| deployment.flywayInitContainer.migrationsConfigmap | string | `nil` | Configmap with migrations |
| deployment.flywayInitContainer.ndMigrationConfigmap | string | `nil` | Configmap with migrations for a second Flyway execution in the same container; mutually exclusive with ndMigrationDomain |
| deployment.flywayInitContainer.ndMigrationDomain | string | `nil` | Domain key used to select migrations from root migrations map for a second Flyway execution in the same container; mutually exclusive with ndMigrationConfigmap |
| deployment.flywayInitContainer.version | string | `"8.2.3"` | Flyway container image version |
| deployment.image | object | `{"digest":null,"imagePullPolicy":"Always","repositoryName":null,"repositoryPrefix":null,"tag":null}` | Microservice image configuration |
| deployment.image.digest | string | `nil` | Image digest |
| deployment.image.imagePullPolicy | string | `"Always"` | Image pull policy |
| deployment.image.repositoryName | string | `nil` | Alternative image name |
| deployment.image.repositoryPrefix | string | `nil` | Image repository |
| deployment.image.tag | string | `nil` | Image tag |
| deployment.metadata.annotations | object | `nil` | Additional annotations to apply to Deployment metadata |
| deployment.metadata.labels | object | `nil` | Additional labels to apply to Deployment metadata |
| deployment.podTemplateMetadata.annotations | object | `nil` | Additional annotations to apply to Pod `spec.template.metadata` |
| deployment.podTemplateMetadata.labels | object | `nil` | Additional labels to apply to Pod `spec.template.metadata` |
| deployment.postStartHook.command | array | `nil` | Command to run in the postStart hook |
| deployment.postStartHook.create | bool | `false` | Enable postStart hook |
| deployment.preStopHookGracefulTermination.create | bool | `true` | Enable preStop hook for graceful termination |
| deployment.preStopHookGracefulTermination.durationSeconds | int | `30` | Duration in seconds for the preStop hook to complete |
| deployment.replicas | int | `nil` | Number of desired replicas for the service being deployed |
| deployment.resources | object | `{"limits":{"cpu":null,"memory":null},"requests":{"cpu":null,"memory":null}}` | K8s container resources requests and limits |
| deployment.securityContext | object | `{"allowPrivilegeEscalation":false}` | Pod securityContext, applied to main container |
| deployment.strategy | object | `{"rollingUpdate":{"maxSurge":"25%","maxUnavailable":"0%"},"type":"RollingUpdate"}` | Rollout strategy |
| enableLookup | bool | `true` | Enable Resources lookup on K8s cluster to resolve referenced values |
| externalSecrets.app.create | bool | `false` | Enable ExternalSecret creation |
| externalSecrets.app.data | list | `[]` | List of individual secret keys to sync from external secret manager. When externalSecrets.app.create is true, each secretKey is automatically injected as an env var in the Deployment, referencing externalSecrets.app.targetSecret.name (defaults to the service name). This is the ExternalSecret equivalent of the top-level "configmap" field. |
| externalSecrets.app.refreshInterval | string | `"0"` | Refresh interval for the secret (e.g., "1h", "30m"), used only when `refreshPolicy` is `Periodic` |
| externalSecrets.app.refreshPolicy | string | `"OnChange"` | Refresh policy for the secret, allowed values: [ "CreatedOnce", "Periodic", "OnChange" ]. `refreshInterval` is only honoured with `Periodic` |
| externalSecrets.app.secretStoreRef | object | `{"kind":"SecretStore","name":""}` | Reference to SecretStore or ClusterSecretStore |
| externalSecrets.app.targetSecret | object | `{"creationPolicy":"Merge","deletionPolicy":"Retain","name":""}` | Target Kubernetes Secret configuration |
| externalSecrets.app.targetSecret.creationPolicy | string | `"Merge"` | Creation policy: Owner, Orphan, Merge, None |
| externalSecrets.app.targetSecret.deletionPolicy | string | `"Retain"` | Deletion policy: Retain, Delete |
| externalSecrets.app.targetSecret.name | string | `""` | Name of the target secret (defaults to microservice name) |
| externalSecrets.flywayInitContainer.create | bool | `false` | Enable ExternalSecret creation |
| externalSecrets.flywayInitContainer.data | list | `[]` | List of individual secret keys to sync from external secret manager. When externalSecrets.flywayInitContainer.create is true, each secretKey is automatically injected as an env var in the Deployment, referencing externalSecrets.flywayInitContainer.targetSecret.name (defaults to the service name). This is the ExternalSecret equivalent of the top-level "configmap" field. |
| externalSecrets.flywayInitContainer.refreshInterval | string | `"0"` | Refresh interval for the secret (e.g., "1h", "30m"), used only when `refreshPolicy` is `Periodic` |
| externalSecrets.flywayInitContainer.refreshPolicy | string | `"OnChange"` | Refresh policy for the secret, allowed values: [ "CreatedOnce", "Periodic", "OnChange" ]. `refreshInterval` is only honoured with `Periodic` |
| externalSecrets.flywayInitContainer.secretStoreRef | object | `{"kind":"SecretStore","name":""}` | Reference to SecretStore or ClusterSecretStore |
| externalSecrets.flywayInitContainer.targetSecret | object | `{"creationPolicy":"Merge","deletionPolicy":"Retain","name":""}` | Target Kubernetes Secret configuration |
| externalSecrets.flywayInitContainer.targetSecret.creationPolicy | string | `"Merge"` | Creation policy: Owner, Orphan, Merge, None |
| externalSecrets.flywayInitContainer.targetSecret.deletionPolicy | string | `"Retain"` | Deletion policy: Retain, Delete |
| externalSecrets.flywayInitContainer.targetSecret.name | string | `""` | Name of the target secret (defaults to microservice name) |
| gateway.httpRoute.annotations | object | `{}` | Annotations to apply to the HTTPRoute resource |
| gateway.httpRoute.create | bool | `false` | Enable Gateway API HTTPRoute generation; requires service.create and service.containerPort, the route sends traffic to the microservice Service. Independent of ingress.create: both can be enabled at once. |
| gateway.httpRoute.hostnames | list | `[]` | Hostnames the route matches; required when gateway.httpRoute.create is true, 1 to 16 items. Support templating; each must render a valid Gateway API hostname (lowercase, no scheme or port, optional leading "*.", at most 253 characters). |
| gateway.httpRoute.parentRefs | list | `[]` | Gateways the route attaches to; required when gateway.httpRoute.create is true, at least one item. Each item must contain: name (string); namespace (string) and sectionName (string, the Gateway listener) are optional. name, namespace and sectionName support templating and must not render empty: to leave namespace or sectionName out, omit the key. Example:   parentRefs:     - name: external       namespace: envoy-gateway-system |
| gateway.httpRoute.rules | list | `[]` | Route rules; when empty, a single rule matches every path (PathPrefix "/"). Each item may contain matches (list of Gateway API HTTPRouteMatch), filters (list of Gateway API HTTPRouteFilter) and timeouts, rendered as-is: rules don't support templating. A rule without matches gets the default match (PathPrefix "/") written out. Header and queryParam matches must set type, name and value. Every match must set path (type, and value starting with "/" for Exact and PathPrefix), like ingress rules set path and pathType: the API server would otherwise add a default path and ArgoCD would see the route as drifted. Gateway API limits: 16 rules, 64 matches per rule and 128 across all rules, 16 filters per rule, 16 headers and 16 queryParams per match. backendRefs cannot be set: they are the microservice Service, except on rules with a RequestRedirect filter, which the Gateway API requires without backendRefs. Example:   rules:     - matches:         - path:             type: PathPrefix             value: /api       filters:         - type: URLRewrite           urlRewrite:             path:               type: ReplacePrefixMatch               replacePrefixMatch: /       timeouts:         request: 120s |
| gateway.httpRoute.timeouts | object | `{}` | Default Gateway API timeouts (request, backendRequest) for every rule; a rule with its own rules[].timeouts uses those instead, as a whole, and `timeouts: {}` turns them off for that rule. When unset, the Gateway implementation's default applies. Durations use the Gateway API format (e.g. 30s, 2m); backendRequest must not exceed request. Example:   timeouts:     request: 30s     backendRequest: 30s |
| ingress.annotations | list | `{}` | list of annotations to apply to the Ingress resource |
| ingress.applicationPath | string | `nil` | Path prefix for the ALB ingress rule; used when ingress.type is "alb" |
| ingress.create | bool | `false` | ingress.create and service.targetGroupArn must be mutually exclusive. |
| ingress.groupName | string | `"interop-be"` | Group name for ALB Ingresses, used to associate multiple ingresses to the same ALB when using AWS Load Balancer Controller; used when ingress.type is "alb" |
| ingress.groupOrder | int | `nil` | ALB group order annotation value (`alb.ingress.kubernetes.io/group.order`); optional, used when ingress.type is "alb". Can be 0. |
| ingress.host | string | `nil` | Hostname for the ALB ingress rule; used when ingress.type is "alb" |
| ingress.ingressClassName | string | `nil` |  |
| ingress.rules | list | `nil` | List of ingress rules; required when ingress.type is "generic", must be null (~) or omitted when type is "alb". Each item must contain: host (string), path (string), pathType (Prefix|Exact|ImplementationSpecific). Example:   rules:     - host: api.example.com       path: /api       pathType: Prefix     - host: api.example.com       path: /health       pathType: Exact |
| ingress.type | string | `nil` |  |
| migrations | object | `{}` | Catalog of Flyway migrations keyed by migration domain. The selected key must match deployment.flywayInitContainer.migrationDomain. Example: migrations:   flyway-digest-tracking:     V1__Init.sql: |-       CREATE SCHEMA IF NOT EXISTS "${NAMESPACE}_digest_tracking"; |
| name | string | `nil` | Name of the service that will be deployed on K8s cluster |
| namespace | string | `nil` | Namespace hosting the service that will be deployed on K8s cluster |
| podDisruptionBudget.create | bool | `false` | Enable PodDisruptionBudget creation |
| podDisruptionBudget.maxUnavailable | int|string | `nil` | The maximum number of pods that can be unavailable. Can be an absolute number or a percentage (e.g., "1" or "10%") |
| podDisruptionBudget.minAvailable | int|string | `nil` | The minimum number of pods that must be available. Can be an absolute number or a percentage (e.g., "30%") |
| podDisruptionBudget.unhealthyPodEvictionPolicy | string | `nil` | Defines how unhealthy pods are considered for eviction. Allowed values: [ "IfHealthyBudget", "AlwaysAllow" ] |
| service.albHealthcheck | object | `{"path":null,"port":null,"protocol":null,"successCodes":null}` | ALB healthcheck config |
| service.containerPort | string | `nil` |  |
| service.create | bool | `false` | Enable K8s Service deployment generation |
| service.enableManagement | bool | `true` | Enable container management port |
| service.enableMonitoring | bool | `true` | Enable container monitoring port |
| service.ipAddressType | string | `nil` | IP address type for the target group, allowed values: [ "ipv4", "ipv6" ] |
| service.managementPort | int | `8558` |  |
| service.monitoringPort | int | `9095` |  |
| service.portName | string | `nil` | Service port name |
| service.targetGroupArn | string | `nil` | Target Group ARN for the service, used to create a TargetGroupBinding |
| service.targetPort | string | `nil` |  |
| service.targetType | string | `nil` |  |
| service.type | enum | `"ClusterIP"` | K8s Service type, allowed values: [ "ClusterIP", "NodePort" ] |
| serviceAccount.create | bool | `true` | Enable ServiceAccount creation |
| serviceAccount.roleArn | string | `nil` | ServiceAccount roleARN |
| techStack | enum | `nil` | Defines the technology used to develop the container. The following values are allowed: [ "nodejs", "frontend"] |

KEDA note: setting `autoscaling.keda.paused` controls the `autoscaling.keda.sh/paused` annotation on the generated ScaledObject. The annotation is always rendered and defaults to `"false"` when the field is omitted.

## 1. Microservice Deployment Configuration

### 1.1. Env

#### 1.1.1. <ins>configmap - Referencing the MicroService ConfigMap</ins>
To reference a key from the specific microservice ConfigMap, a key/value pair must be added in the "configmap" block in the microservice-specific _values.yaml_ file.
The key/value pair must be defined as follows:
* Key: it is mapped to the name of the environment variable used by the Deployment and, at the same time, to the key defined in the ConfigMap; therefore both keys are identical;
* Value: it is the actual value associated with the previously defined key

Note: names used as Kubernetes environment variables are validated with the pattern `^[A-Za-z_][A-Za-z0-9_]*$`. For this reason, names such as `KEY-1`, `STA-GE`, or `MY-VAR` are rejected, while valid examples are `KEY_1`, `STAGE`, or `MY_VAR`.

Declaring the "configmap" section in the _values.yaml_ file of a specific microservice will apply the following automations:
* a ConfigMap will be created with the same "name" as the microservice Deployment;
* the "data" field of such ConfigMap will be populated with all key/value pairs defined in "configmap"
* a reference will be added to the Deployment in the "env" section for each key/value pair defined in the microservice ConfigMap

Defining the following example configuration in the microservice _values.yaml_, for example "agreement-management" for "qa" environment:

```
# /microservices/agreement-management/qa/values.yaml

configmap:
    ENV_FIELD_KEY: "ENV_FIELD_VALUE"
```

a ConfigMap dedicated to the microservice will be created, containing the provided data:

```
apiVersion: v1
kind: ConfigMap
metadata:
  name: "microservice-configmap-name"
  namespace: "..."
data:
  ENV_FIELD_KEY: "ENV_FIELD_VALUE"
```

and a reference will be added to the Deployment in the _env_ section:

```
env:
  - name: ENV_FIELD_KEY
    valueFrom:
      configMapKeyRef:
        name: "microservice-configmap-name"
        key: ENV_FIELD_KEY
```

There is no limit to the number of environment variables configurable in the "configmap" section.

#### 1.1.2. <ins>envFromConfigmaps - Referencing an external ConfigMap</ins>

To reference a key from an external ConfigMap, a key/value pair must be added in the "deployment.envFromConfigmaps" block in the microservice-specific _values.yaml_ file.
The key/value pair must be defined as follows:
* Key: it is mapped to the name of the environment variable used by the Deployment
* Value: it is composed of two values separated by the "." character; the first value is the name of the referenced external ConfigMap, the second value is the desired key defined in the ConfigMap

Defining the following example configuration in the microservice _values.yaml_, for example "agreement-management" for "qa" environment:

```
# /microservices/agreement-management/qa/values.yaml

deployment:
  envFromConfigmaps:
    CUSTOM_LABEL: "external-configmap-name.REFERENCED_LABEL"
```

a reference will be added to the Deployment in the _env_ section:

```
env:
  - name: CUSTOM_LABEL
    valueFrom:
      configMapKeyRef:
        name: "external-configmap-name"
        key: REFERENCED_LABEL
```

There is no limit to the number of environment variables configurable in the "envFromConfigmaps" section.

#### 1.1.3. <ins>envFromSecrets - Referencing an external Secret</ins>

To reference a key from an external Secret, a key/value pair must be added in the "deployment.envFromSecrets" block in the microservice-specific _values.yaml_ file.
The key/value pair must be defined as follows:
* Key: it is mapped to the name of the environment variable used by the Deployment
* Value: it is composed of two values separated by the "." character; the first value is the name of the referenced external Secret, the second value is the desired key defined in the Secret

Defining the following example configuration in the microservice _values.yaml_, for example "agreement-management" for "qa" environment:

```
# /microservices/agreement-management/qa/values.yaml

deployment:
  envFromSecrets:
    CUSTOM_LABEL: "external-secret-name.REFERENCED_LABEL"
```

a reference will be added to the Deployment in the _env_ section:

```
- name: CUSTOM_LABEL
  valueFrom:
    secretKeyRef:
        name: "external-secret-name"
        key: REFERENCED_LABEL
```

There is no limit to the number of environment variables configurable in the "envFromSecrets" section.

#### 1.1.4 <ins>env - Defining custom environment variables</ins>

To define a custom environment variable for the Deployment, a key/value pair must be added in the "deployment.env" block in the microservice-specific _values.yaml_ file.
Defining the following example configuration in the microservice _values.yaml_, for example "agreement-management" for "qa" environment:

```
# /microservices/agreement-management/qa/values.yaml

deployment:
  env:
    ENV_NAME: "ENV_VALUE"
```

a reference will be added to the Deployment in the _env_ section:

```
- env:
  - name: "ENV_NAME"
    value: "ENV_VALUE"
```

There is no limit to the number of environment variables configurable in the "env" section.

#### 1.1.5 <ins>envFromFieldRef - Referencing Pod fields</ins>

To expose Pod fields at container runtime, the "fieldRef" field can be used, as per the official [Kubernetes documentation](https://kubernetes.io/docs/concepts/workloads/pods/downward-api/#downwardapi-fieldRef).
A field exposed with "fieldRef" can be referenced in the Deployment of a microservice, for example "agreement-management" for "qa" environment, by adding the following configuration to the _values.yaml_ file:

```
# /microservices/agreement-management/qa/values.yaml

deployment:
  envFromFieldRef:
    NAMESPACE: "metadata.namespace"
```

This configuration is mapped in the Deployment as follows:

```
env:
 - name: "NAMESPACE"
   valueFrom:
     fieldRef:
       fieldPath: "metadata.namespace"
```

There is no limit to the number of environment variables configurable in the "envFromFieldRef" section.

### 1.2 Volumes

The following describes the configurations to add to the microservice _values.yaml_ file to add one or more volumes and volumeMounts.

**Volumes**
Following the official Kubernetes documentation on [Volumes](https://kubernetes.io/docs/concepts/storage/volumes/), to add a volume it is necessary to update the _values.yaml_ file of the microservice to configure, for example "agreement-management" for "qa" environment, using the following syntax:

```
# /microservices/agreement-management/qa/values.yaml

deployment:
  volumes:
    - name: categories-index-volume
      emptyDir: {}
```

The "volumes" field can contain the definition of one or more objects.

**Volume Mounts**
To add a volumeMounts entry related to a configured volume, the _values.yaml_ file of the microservice to configure must be updated, for example "agreement-management" for "qa" environment, using the following syntax:

```
# /microservices/agreement-management/qa/values.yaml

deployment:
  volumeMounts:
    - name: categories-index-volume
      mountPath: /opt/docker/index/categories
```

The "volumeMounts" field can contain the definition of one or more objects.

---

## 2. FlyWay init container

Some microservices may need to use Flyway for database migration management; to fulfil this requirement, it is possible to enable a Flyway init container by adding the following configuration to the _values.yaml_, for example for the "agreement-management" service in the "qa" environment:

```
# /microservices/agreement-management/qa/values.yaml

deployment:
  flywayInitContainer:
    create: true
```

### 2.1 Migrations source selection

Two mutually exclusive options are supported to provide Flyway SQL migrations:

* `deployment.flywayInitContainer.migrationDomain`: selects a key from root-level `migrations` and renders a dedicated ConfigMap. Its name is `<name>-<migrationDomain>` when the domain starts with `flyway` and `<name>-flyway-<migrationDomain>` otherwise.
Note: `<name>` is the Deployment name (`values.name`).
Services sharing a migration domain must have distinct names within the namespace.

* `deployment.flywayInitContainer.migrationsConfigmap`: uses an existing ConfigMap already present in the namespace.

`migrationDomain` and `migrationsConfigmap` cannot be set together.

An optional second Flyway execution (same container, same action) can be configured with the mutually exclusive `deployment.flywayInitContainer.ndMigrationDomain` (key of root-level `migrations`, ConfigMap named like `migrationDomain`) or `deployment.flywayInitContainer.ndMigrationConfigmap` (existing ConfigMap). Its migrations are mounted at `/flyway/sql-nd` and run after the first execution.

Example using `migrationDomain`:

```yaml
deployment:
  flywayInitContainer:
    create: true
    migrationDomain: agreement-domain

migrations:
  agreement-domain:
    V1__Init.sql: |-
      CREATE TABLE IF NOT EXISTS public.agreement(id UUID PRIMARY KEY);
    V2__Patch.sql: |-
      ALTER TABLE public.agreement ADD COLUMN created_at TIMESTAMP;
```

Example using existing `migrationsConfigmap`:

```yaml
deployment:
  flywayInitContainer:
    create: true
    migrationsConfigmap: existing-migrations-configmap
```

For the container to start correctly, the following ConfigMaps and Secrets must be present in the cluster/namespace where the microservice is deployed:

* ConfigMap "interop-be-db-commons" - common DB configurations, referenced keys listed below:
  * POSTGRES_HOST
  * POSTGRES_PORT
  * POSTGRES_DB
* Microservice ConfigMap - specific configuration for the microservice to deploy, expected fields in the microservice _values.yaml_ listed below:
  ```
  # /microservices/agreement-management/qa/values.yaml

  deployment:
    flywayInitContainer:
      create: true
      envFromConfigmaps:
        postgresSchema: "agreement-management.postgresSchema"
  ```
* Secret "postgres" - postgres DB secret, referenced keys listed below:
  * POSTGRES_USR
  * POSTGRES_PSW

The following resource configuration is automatically applied to the container and cannot currently be modified:

```
# /interop-eks-microservice-chart/templates/deployment.yaml

resources:
  requests:
    memory: "64Mi"
    cpu: "10m"
  limits:
    memory: "1Gi"
    cpu: "500m"
```

---

## 3.  Ingress

To enable Ingress for a microservice, define:

```
# /microservices/<microservice>/<env>/values.yaml

ingress:
  create: true
```

`ingress.create` and `service.targetGroupArn` are mutually exclusive.

Ingress behavior depends on `ingress.type`.

### 3.1 ALB ingress (`ingress.type: "alb"`)

When `type` is `alb`, the chart renders `templates/ingress-alb.yaml`.

Main fields:
- `groupName` (default: `interop-be`)
- `groupOrder` (optional; `0` is valid)
- `host` (optional)
- `applicationPath` (optional)

Example:

```
# /microservices/agreement-management/qa/values.yaml

ingress:
  create: true
  type: "alb"
  groupName: "custom-group-name"
  groupOrder: 1
  host: "*.dev.interop.pagopa.it"
  applicationPath: "/api-gateway"
```

### 3.2 Generic ingress (`ingress.type: "generic"`)

When `type` is `generic`, the chart renders `templates/ingress-generic.yaml`.

When `create: true` and `type: "generic"`, these fields are required:
- `ingressClassName`
- `rules` (at least one entry)

Each rule item must define:
- `host` (non-empty string)
- `path` (non-empty string)
- `pathType` (`Prefix`, `Exact`, or `ImplementationSpecific`)

Rules sharing the same host are grouped automatically under one host entry with multiple paths.

Example:

```
# /microservices/agreement-management/qa/values.yaml

ingress:
  create: true
  type: "generic"
  ingressClassName: "nginx"
  annotations:
    nginx.ingress.kubernetes.io/ssl-redirect: "true"
  rules:
    - host: "api.dev.interop.pagopa.it"
      path: "/api"
      pathType: Prefix
    - host: "api.dev.interop.pagopa.it"
      path: "/health"
      pathType: Exact
```

If `ingress.type` is `alb`, `ingress.rules` can be `null` (for example `rules: ~`) or omitted.

### 3.3 Gateway API HTTPRoute (`gateway.httpRoute`)

When `gateway.httpRoute.create` is `true`, the chart renders `templates/httproute.yaml`: a Gateway API `HTTPRoute` (`gateway.networking.k8s.io/v1`) sending traffic to the microservice Service, on `service.servicePort` or, when unset, `service.containerPort`. It requires `service.create` and `service.containerPort`.

It's independent of `ingress.create`: a microservice can have both, for example while moving from an Ingress to a Gateway.

When `create: true`, these fields are required:
- `parentRefs` (at least one entry): the Gateways the route attaches to. Each entry must define `name`; `namespace` (defaults to the route namespace) and `sectionName` (a Gateway listener) are optional.
- `hostnames` (1 to 16 entries). A route without hostnames would match every hostname of the Gateway listener, taking traffic meant for other services. Each must render a valid Gateway API hostname: lowercase, no scheme or port, optionally starting with `*.`, at most 253 characters.

`rules` is optional: when empty, the chart renders a single rule matching every path (`PathPrefix` `/`). A rule without `matches` gets that same match written out, as the API server would add it. Each rule can define:
- `matches`: Gateway API [HTTPRouteMatch](https://gateway-api.sigs.k8s.io/reference/spec/#httproutematch) list (`path`, `headers`, `queryParams`, `method`), rendered as-is; unknown keys are rejected, since a misspelled match would match every path. Every match must set `path` with `type` and `value` (starting with `/` for `Exact` and `PathPrefix`), as Ingress rules set `path` and `pathType`: otherwise the API server adds a default path and ArgoCD sees the route as drifted. To match on headers only, use `path: {type: PathPrefix, value: /}`. Header and query parameter matches must set `type` (`Exact` or `RegularExpression`), `name` and `value`, for the same reason
- `filters`: Gateway API [HTTPRouteFilter](https://gateway-api.sigs.k8s.io/reference/spec/#httproutefilter) list, rendered as-is. The chart doesn't add the fields the API server defaults (e.g. `statusCode: 302` on `RequestRedirect`): write them out, or enable ArgoCD's `ServerSideDiff`, otherwise ArgoCD sees the route as drifted
- `timeouts`: `request` and `backendRequest`, as Gateway API durations (e.g. `30s`, `2m`)

`backendRefs` cannot be set: every rule sends traffic to the microservice Service, except rules with a `RequestRedirect` filter, which get no `backendRefs` because the Gateway API doesn't allow both.

The Gateway API limits are checked when rendering: 16 rules, 64 matches per rule and 128 across all rules, 16 filters per rule, 16 headers and 16 query parameters per match.

`timeouts` at the `httpRoute` level is the default for every rule; a rule with its own `timeouts` uses those instead, as a whole, so a rule's timeouts are always the ones written in one place. `timeouts: {}` on a rule turns the default off for it, e.g. for long-polling or streaming paths. When neither is set, the Gateway implementation's default applies. `backendRequest` must not exceed `request`: the chart can't check it, the Gateway API rejects the route when it's applied.

`parentRefs` (`name`, `namespace`, `sectionName`) and `hostnames` support templating; the chart fails if one of them renders empty. To leave `namespace` or `sectionName` out, omit the key. `rules` and `timeouts` are rendered as written, without templating.

Minimal example:

```
# /microservices/agreement-management/qa/values.yaml

gateway:
  httpRoute:
    create: true
    parentRefs:
      - name: "external"
        namespace: "envoy-gateway-system"
    hostnames:
      - "api.dev.interop.pagopa.it"
```

Example with a prefix rewrite, a redirect and timeouts:

```
# /microservices/agreement-management/qa/values.yaml

gateway:
  httpRoute:
    create: true
    parentRefs:
      - name: "external"
        namespace: "envoy-gateway-system"
        sectionName: "http"
    hostnames:
      - "api.dev.interop.pagopa.it"
    timeouts:
      request: 30s
    rules:
      - matches:
          - path:
              type: PathPrefix
              value: /api
        filters:
          - type: URLRewrite
            urlRewrite:
              path:
                type: ReplacePrefixMatch
                replacePrefixMatch: /
        timeouts:
          request: 2m
      - matches:
          - path:
              type: Exact
              value: /old-path
        filters:
          - type: RequestRedirect
            requestRedirect:
              path:
                type: ReplaceFullPath
                replaceFullPath: /new-path
              statusCode: 301
```
---

## 4. Service

The following annotations can be enabled and customised for the Service generated for the microservice:

  * alb.ingress.kubernetes.io/healthcheck-path
  * alb.ingress.kubernetes.io/healthcheck-port
  * alb.ingress.kubernetes.io/success-codes

by defining the following attributes in the service _values.yaml_, for example "agreement-management" in "qa" environment:
```
# /microservices/agreement-management/qa/values.yaml

healthcheck:
  path: "/ui"
  port: "8081"
  successCodes: "301"
```

The following mappings apply between annotations and values:

  * "alb.ingress.kubernetes.io/healthcheck-path" is populated with the content of "healthcheck.path"
  * "alb.ingress.kubernetes.io/healthcheck-port" is populated with the content of "healthcheck.port" or, if not present, with "service.port"
  * "alb.ingress.kubernetes.io/success-codes" is populated with the content of "healthcheck.successCodes"

In addition to annotations, it is possible to specify custom ports on which to expose the service by applying the following configuration to the _values.yaml_ file of the microservice being developed, for example "agreement-management" in "qa" environment:

```
# /microservices/agreement-management/qa/values.yaml

service:
  additionalPorts:
    - name: <port name>
      containerPort: <exposed port>
      protocol: <port protocol>
    - name: <port name 2>
      containerPort: <exposed port 2>
      protocol: <port protocol 2>
```

With this mechanism, one or more additional ports can be specified; this configuration is reflected in both the Service and the Kubernetes Deployment, for example:

```
# Agreement-management Service.yaml

apiVersion: v1
kind: Service
metadata:
  name: interop-be-agreement-management
  namespace: qa
  ...
spec:
  type: ClusterIP
  ports:
    - name: name1
      targetPort: 9091
      protocol: tcp
    - name: name2
      targetPort: 9092
      protocol: tcp
  selector:
    app: interop-be-agreement-management
```

```
# Agreement-management Deployment.yaml

# Source: interop-eks-microservice-chart/templates/deployment.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  name: interop-be-agreement-management
  namespace: qa
  ...
spec:
  ...
  template:
    ...
    spec:
      containers:
        - name: interop-be-agreement-management
          ports:
            - name: name1
              containerPort: 9091
              protocol: tcp
            - name: name2
              containerPort: 9092
              protocol: tcp
```
---

## 5. ServiceAccount

By default, a ServiceAccount is automatically created for each microservice deployment. The ServiceAccount creation can be configured by setting the `serviceAccount.create` parameter in the _values.yaml_ file.

### 5.1 Basic ServiceAccount Creation

To create a basic ServiceAccount without AWS IAM role binding, use the following configuration:

```
# /microservices/agreement-management/qa/values.yaml

serviceAccount:
  create: true
```

This will create a ServiceAccount with minimal configuration, without any AWS-specific annotations.

### 5.2 ServiceAccount with AWS IAM Role Binding

To bind a Kubernetes ServiceAccount to an AWS IAM role (for IRSA - IAM Roles for Service Accounts), configure the `roleArn` parameter:

```
# /microservices/agreement-management/qa/values.yaml

serviceAccount:
  create: true
  roleArn: "arn:aws:iam::ACCOUNT_ID:role/ROLE_NAME"
```

When `roleArn` is provided, the chart automatically adds the `eks.amazonaws.com/role-arn` annotation to the ServiceAccount, enabling IRSA in the EKS cluster.

**Note:** The `roleArn` parameter is optional. If not provided, the ServiceAccount is created without AWS IRSA annotations.

---

## 6. Pod Disruption Budget

Pod Disruption Budget (PDB) is a Kubernetes resource that ensures high availability of applications by defining the minimum number of pods that must remain available during voluntary disruptions (e.g., cluster upgrades, node drains, maintenance operations).

### 6.1 Basic Configuration

To enable PodDisruptionBudget creation for a microservice, set `podDisruptionBudget.create: true` in the _values.yaml_ file:

```yaml
# /microservices/agreement-management/qa/values.yaml

podDisruptionBudget:
  create: true
  minAvailable: 1
```

This configuration will create a PodDisruptionBudget resource that ensures at least 1 pod remains available at all times.

### 6.2 Configuration Options

#### 6.2.1 minAvailable

Specifies the minimum number of pods that must be available during a disruption, i.e. after an eviction, at least this many selected Pods must still be Ready.
Use minAvailable when the application has a known minimum capacity or quorum requirement, for example:
* API service: at least 2 healthy replicas must remain.
* Kafka-like or quorum-based service: preserve quorum.
* Stateful service with 5 replicas: require at least 3 healthy members.

Can be an absolute number or a percentage:

```yaml
podDisruptionBudget:
  create: true
  minAvailable: 1              # At least 1 pod must remain available
```

Or using a percentage:

```yaml
podDisruptionBudget:
  create: true
  minAvailable: "50%"          # At least 50% of pods must remain available
```

For a service with a large fleet of replicas, a percentage can make more sense.

#### 6.2.2 maxUnavailable

Specifies the maximum number of pods that can be unavailable during a disruption, i.e. it specifies the upper limit of pods that can be unavailable after voluntary eviction.

It's often the better choice for horizontally scalable services because it naturally adapts as replica count changes.
For example, maxUnavailable: 1 means “one Pod at a time” whether the workload has 3, 5, or 20 replicas.
Kubernetes explicitly recommends this pattern for cases such as a 3-member ZooKeeper StatefulSet.

Can be an absolute number or a percentage. This is an alternative to `minAvailable` and cannot be used together:

```yaml
podDisruptionBudget:
  create: true
  maxUnavailable: 1            # At most 1 pod can be unavailable
```

Or using a percentage:

```yaml
podDisruptionBudget:
  create: true
  maxUnavailable: "10%"        # At most 10% of pods can be unavailable
```

**Note:** Either `minAvailable` or `maxUnavailable` should be defined, but not both.

#### 6.2.3 unhealthyPodEvictionPolicy

Defines how unhealthy pods are considered for eviction. Allowed values are:

- `IfHealthyBudget` (default): Unhealthy pods can be evicted only if the budget for healthy pods is not yet met
- `AlwaysAllow`: Unhealthy pods can always be evicted, irrespective of the budget

```yaml
podDisruptionBudget:
  create: true
  minAvailable: 1
  unhealthyPodEvictionPolicy: "IfHealthyBudget"
```

#### 6.2.4 Percentage Rounding

Percentages are rounded up.

For example:

```
replicas: 3
maxUnavailable: "30%"
```

Thirty percent of three is 0.9 and Kubernetes rounds this up to 1, so one Pod may be disrupted.

Likewise:

```
replicas: 7
minAvailable: "50%"
```

requires four Ready Pods, not three.

Kubernetes warns that percentage-based maxUnavailable can effectively allow a higher percentage of disruption than the literal percentage suggests on small workloads.

For small replica counts, explicit integers are usually clearer:
```
maxUnavailable: 1
```

rather than:
```
maxUnavailable: "33%"
```

### 6.3 Examples

#### Example 1: Ensure at least 2 pods are always available

```yaml
# /microservices/critical-service/prod/values.yaml

podDisruptionBudget:
  create: true
  minAvailable: 2
```

This configuration ensures that at least 2 pods of the microservice remain available at all times, even during cluster maintenance or upgrades.

#### Example 2: Allow at most one pod to be unavailable (percentage-based)

```yaml
# /microservices/standard-service/qa/values.yaml

podDisruptionBudget:
  create: true
  maxUnavailable: "25%"
```

This configuration allows up to 25% of pods to be unavailable during a disruption event.

#### Example 3: Allow graceful eviction of unhealthy pods

```yaml
# /microservices/resilient-service/dev/values.yaml

podDisruptionBudget:
  create: true
  minAvailable: 1
  unhealthyPodEvictionPolicy: "AlwaysAllow"
```

This configuration ensures at least 1 pod remains available, while still allowing unhealthy pods to be evicted to improve cluster stability.

### 6.4 Use Cases

- **Production deployments**: Use PDB to ensure services remain available during cluster updates
- **Multi-replica services**: Protect against accidental disruptions when scaling down nodes
- **Mission-critical applications**: Define strict availability requirements
- **Graceful maintenance**: Allow safe cluster upgrades without service interruption

---

## 7. Deployment Types

### 7.1. TechStack NodeJS

The following describes the Deployment templates used for Microservices developed in NodeJS; to use them, the _techStack_ value must be set in the _values.yaml_ of the specific Microservice.
For example, for the _catalog-process_ service in the _dev-refactor_ environment, the following configuration must be used:

```
# /microservices/catalog-process/dev-refactor/values.yaml

techStack: "nodejs"
```

This configuration is required for all Deployments described below.

#### 7.1.1. <ins>Default NodeJS Microservice Deployment</ins>

The default deployment used for Microservices developed in NodeJS is "deployment.nodejs.yaml"; to use it, the _moduleType_ value must not be set in the _values.yaml_.

This Deployment supports the use of the FlyWay InitContainer; the environment variables used for that container are listed below:

  * POSTGRES_HOST: mapped to the _POSTGRES_HOST_ key of the _interop-be-db-commons_ ConfigMap
  * POSTGRES_PORT: mapped to the _POSTGRES_PORT_ key of the _interop-be-db-commons_ ConfigMap
  * POSTGRES_DB: mapped to the _POSTGRES_DB_ key of the _interop-be-db-commons_ ConfigMap
  * FLYWAY_URL: dynamically composed based on POSTGRES_HOST, POSTGRES_PORT and POSTGRES_DB values retrieved from the _interop-be-db-commons_ ConfigMap
  * FLYWAY_CREATE_SCHEMAS: set to _true_
  * FLYWAY_PLACEHOLDER_REPLACEMENT: set to _true_
  * FLYWAY_SCHEMAS: mapped to the key defined in _deployment.flyway.postgresSchema_ in the microservice ConfigMap
  * FLYWAY_PLACEHOLDERS_APPLICATIONSCHEMA: mapped to the key defined in _deployment.flyway.postgresSchema_ in the microservice ConfigMap
  * FLYWAY_USER: mapped to the _POSTGRES_USR_ key of the common Secret "postgres"
  * FLYWAY_PASSWORD: mapped to the _POSTGRES_PSW_ key of the common Secret "postgres"

For the main container, the following environment variables are defined:
  * NAMESPACE: mapped to the fieldRef metadata.namespace
  * REQUIRED_CONTACT_POINT_NR: mapped to the _replicas_ value defined in the _values.yaml_
  * DEV_ENDPOINTS_ENABLED: mapped to the DEV_ENDPOINTS_ENABLED key of the common ConfigMap _interob-be-commons_

#### 7.1.2. <ins>Generic Consumer Deployment</ins>

The "deployment.nodejs.generic-consumer.yaml" deployment is currently in use only for the _dev-refactor_ environment and for the following microservices:
  * authorization-updater
  * notifier-seeder

It can be activated by setting the **moduleType** value in the microservice _values.yaml_, for example for _authorization-updater_ in the _dev-refactor_ environment:

```
# /microservices/authorization-updater/dev-refactor/values.yaml

techStack: "nodejs"
moduleType: "generic-consumer"
```

Unlike the default Deployment, the following environment variables are defined for the main container:
  * LOG_LEVEL: mapped to the value defined in _deployment.logLeveL_
  ```
  deployment:
    logLeveL_: "INFO"
  ```
  * KAFKA_BROKERS: mapped to the _KAFKA_BROKERS_ key of the common ConfigMap "common-kafka"

This Deployment does not use the FlyWay InitContainer.

#### 7.1.3. <ins>Process Microservice Deployment</ins>

The "deployment.nodejs.process-microservice.yaml" deployment is currently in use only for the _dev-refactor_ environment and for the following microservice:
  * catalog-process

It can be activated by setting the **moduleType** value in the microservice _values.yaml_, for example for _catalog-process_ in the _dev-refactor_ environment:

```
# /microservices/catalog-process/dev-refactor/values.yaml

techStack: "nodejs"
moduleType: "process-ms"
```

This Deployment supports the use of the FlyWay InitContainer; unlike the default Deployment, specific keys from the common ConfigMap **common-event-store** are used:

  * POSTGRES_HOST: mapped to the _EVENTSTORE_DB_HOST_ key of the ConfigMap
  * POSTGRES_PORT: mapped to the _EVENTSTORE_DB_PORT_ key of the ConfigMap
  * POSTGRES_DB: mapped to the _EVENTSTORE_DB_NAME_ key of the ConfigMap

Furthermore, still for the init container, the following environment variables are defined:
  * FLYWAY_URL: dynamically composed based on the values of EVENTSTORE_DB_HOST, EVENTSTORE_DB_PORT and EVENTSTORE_DB_NAME retrieved from the aforementioned ConfigMap
  * POSTGRES_DB: mapped to the _EVENTSTORE_DB_NAME_ key of the common ConfigMap "common-event-store"
  * FLYWAY_USER: mapped to the _POSTGRES_USR_ key of the common ConfigMap "event-store"
  * FLYWAY_PASSWORD: mapped to the _POSTGRES_PSW_ key of the common Secret "event-store"
  * FLYWAY_SCHEMAS: mapped to the _EVENTSTORE_DB_SCHEMA_ key of the microservice-specific ConfigMap
  * FLYWAY_PLACEHOLDERS_APPLICATIONSCHEMA: mapped to the _EVENTSTORE_DB_SCHEMA_ key of the microservice-specific ConfigMap

For the main container, the following environment variables are defined:
  * PORT: mapped to the value defined in _service.containerPort_
  ```
  service:
    containerPort: 8080
  ```
  * HOST: mapped to the value defined in _deployment.host_
  ```
  deployment:
    host: "0.0.0.0"
  ```
  * LOG_LEVEL: mapped to the value defined in _deployment.logLeveL_
  ```
  deployment:
    logLeveL_: "INFO"
  ```
  * EVENTSTORE_DB_HOST: mapped to the _EVENTSTORE_DB_HOST_ key of the common ConfigMap "common-event-store"
  * EVENTSTORE_DB_NAME: mapped to the _EVENTSTORE_DB_NAME_ key of the common ConfigMap "common-event-store"
  * EVENTSTORE_DB_PORT: mapped to the _EVENTSTORE_DB_PORT_ key of the common ConfigMap "common-event-store"
  * EVENTSTORE_DB_USERNAME: mapped to the _POSTGRES_USR_ key of the common ConfigMap "event-store"
  * EVENTSTORE_DB_PASSWORD: mapped to the _POSTGRES_PSW_ key of the common Secret "event-store"
  * EVENTSTORE_DB_USE_SSL: set to "true"
  * READMODEL_DB_HOST: mapped to the _READMODEL_DB_HOST_ key of the common ConfigMap "common-read-model"
  * READMODEL_DB_NAME: mapped to the _READMODEL_DB_NAME_ key of the common ConfigMap "common-read-model"
  * READMODEL_DB_PORT: mapped to the _READMODEL_DB_PORT_ key of the common ConfigMap "common-read-model"
  * READMODEL_DB_USERNAME: mapped to the _READONLY_USR_ key of the common ConfigMap "read-model"
  * READMODEL_DB_PASSWORD: mapped to the _READONLY_PSW_ key of the common Secret "read-model"

#### 7.1.4. <ins>Read Model Writer Deployment</ins>

The "deployment.nodejs.read-model-writer.yaml" deployment is currently in use only for the _dev-refactor_ environment and for the following microservice:
  * catalog-read-model-writer

It can be activated by setting the **moduleType** value in the microservice _values.yaml_, for example for _catalog-read-model-writer_ in the _dev-refactor_ environment:

```
# /microservices/catalog-read-model-writer/dev-refactor/values.yaml

techStack: "nodejs"
moduleType: "read-model-writer"
```

Unlike the default Deployment, the following environment variables are defined for the main container:
  * PORT: mapped to the value defined in _service.containerPort_
    ```
    service:
      containerPort: 8080
    ```
  * HOST: mapped to the value defined in _deployment.host_
  ```
  deployment:
    host: "0.0.0.0"
  ```
  * LOG_LEVEL: mapped to the value defined in _deployment.logLeveL_
  ```
  deployment:
    logLeveL_: "INFO"
  ```
  * KAFKA_BROKERS: mapped to the _KAFKA_BROKERS_ key of the common ConfigMap "common-kafka"
  * READMODEL_DB_HOST: mapped to the _READMODEL_DB_HOST_ key of the common ConfigMap "common-read-model"
  * READMODEL_DB_NAME: mapped to the _READMODEL_DB_NAME_ key of the common ConfigMap "common-read-model"
  * READMODEL_DB_PORT: mapped to the _READMODEL_DB_PORT_ key of the common ConfigMap "common-read-model"
  * READMODEL_DB_USERNAME: mapped to the _READMODEL_DB_USERNAME_ key of the common ConfigMap "common-read-model"
  * READMODEL_DB_PASSWORD: mapped to the _PROJECTION_PSW_ key of the common Secret "read-model"

This Deployment does not use the FlyWay InitContainer.

#### 7.1.5 Frontend Deployment

The "deployment.frontend.yaml" deployment is used by services with "techStack" set to "frontend";
in addition to the fields required by a generic deployment, as described above, an additional "frontend" field can be specified,
where the following keys can be defined:
  1. env.js
  2. nginx
  3. additionalAssets

#### env.js
The "env.js" field has this format:
```
frontend:
  env.js:
    window.pagopa_env:
      KEY: "VALUE1"
      KEY2: "VALUE2" # This value is overridden by the next one due to the duplicate key
      KEY2: "VALUE2.1"
      fromConfigmaps:
        EVENTSTORE_DB_HOST: "common-event-store.EVENTSTORE_DB_HOST"
        EVENTSTORE_DB_NAME: "common-event-store.EVENTSTORE_DB_NAME"
```
where:
  - "window.pagopa_env": will be used to populate the configmap associated with the frontend deployment. A name other than "window.pagopa_env" can be used
  - KEY: is a generic key with a plain value used to populate the content of "window.pagopa_env". More than one key/value pair can be defined; duplicate keys will be ignored giving precedence to the last one defined
  - fromConfigmaps: is a special key used to define a list of key/value pairs where the value is composed of a prefix, which defines a ConfigMap to reference, and a suffix, which defines the key to look up in the ConfigMap, separated by a dot; the value referenced by the prefix/suffix pair will be looked up in the declared ConfigMap and the resulting value inserted into "window.pagopa_env". The same rules for keys described above also apply to those defined in "fromConfigmaps"

This section is about the generated frontend JavaScript object, not Kubernetes container environment variables. Therefore the validation rule `^[A-Za-z_][A-Za-z0-9_]*$` applies to `deployment.env`, `configmap`, and `externalSecrets.*.data`, but not to the JS object keys inside `window.pagopa_env`. If a JS property contains a hyphen (for example `STA-GE`), it must be accessed via bracket notation such as `window.pagopa_env["STA-GE"]`.

The result of computing the previous code snippet, within the ConfigMap generated for the frontend deployment, will have this format:
```
env.js: |-
  window.pagopa_env =
    {
      "KEY": "VALUE1",
      "KEY2": "VALUE2.1",
      "EVENTSTORE_DB_HOST": "xxxxxx.eu-south-1.rds.amazonaws.com",
      "EVENTSTORE_DB_NAME": "dbname"
    }
```

#### additionalAssets
The "additionalAssets" field has this format:
```
frontend:
  additionalAssets:
    - tool.js
    - env.js
```
It is used to define a list of keys used in the Frontend deployment.
These values are handled in the deployment to automatically generate references to volumes and volumeMounts as follows:

```
# Source: interop-eks-microservice-chart/templates/deployment.frontend.yaml
apiVersion: apps/v1
kind: Deployment
metadata:
  ...
spec:

  template:
    ...
    spec:
      containers:
        - name: test-frontend
          image: "000000000000.dkr.ecr.eu-central-1.amazonaws.com/test-frontend:latest"
          ...
          volumeMounts:
            - name: tool-js
              mountPath: /usr/share/nginx/html/ui/tool.js
              subPath: tool.js
              readOnly: true
            - name: env-js
              mountPath: /usr/share/nginx/html/ui/env.js
              subPath: env.js
              readOnly: true
      volumes:
        - name: tool-js
          configMap:
            defaultMode: 420
            name: test-frontend
            items:
              - key: tool.js
                path: tool.js
        - name: env-js
          configMap:
            defaultMode: 420
            name: test-frontend
            items:
              - key: env.js
                path: env.js
```

Example values.yaml configuration specific to Frontend deployments only:

frontend:
  env.js:
    window.pagopa_env:
      KEY: "VALUE1"
      KEY_2: "VALUE2"
      fromConfigmaps:
        EVENTSTORE_DB_HOST: "common-event-store.EVENTSTORE_DB_HOST"
        EVENTSTORE_DB_NAME: "common-event-store.EVENTSTORE_DB_NAME"
  # tools.js is ignored
  tool.js:
    window.pagopa_env:
      KEY: "VALUE1"
      KEY_2: "VALUE2"
      KEY_2: "VALUE2"
      fromConfigmaps:
        EVENTSTORE_DB_HOST: "common-event-store.EVENTSTORE_DB_HOST"
        EVENTSTORE_DB_NAME: "common-event-store.EVENTSTORE_DB_NAME"
        AGREEMENT_OUTBOUND_TOPIC: "common-kafka.AGREEMENT_OUTBOUND_TOPIC"
        READMODEL_DB_HOST: "common-read-model.READMODEL_DB_HOST"
  nginx:
    default.conf: |-
      server {
        listen       80;
        listen  [::]:80;
        server_name  localhost;
        absolute_redirect off;

        location /ui {
            root   /usr/share/nginx/html;
            sub_filter_once off;
            sub_filter_types *;
            sub_filter **CSP_NONCE** $request_id;
            add_header Content-Security-Policy "default-src 'self'; object-src 'none'; connect-src 'self' https://test.s3.eu-central-1.amazonaws.com; script-src 'nonce-$request_id'; style-src 'self' 'unsafe-inline'; worker-src 'none'; font-src 'self'; img-src 'self' data:; base-uri 'self'";
            add_header Strict-Transport-Security "max-age=31536000";
            add_header X-Content-Type-Options "nosniff";
            add_header X-Frame-Options "SAMEORIGIN";
            add_header Referrer-Policy "no-referrer";
            rewrite /ui/index.html /ui permanent;
            try_files $uri /ui/index.html =404;
        }

        error_page   500 502 503 504  /50x.html;
        location = /50x.html {
            root   /usr/share/nginx/html;
        }
      }
  additionalAssets:
    - tool.js
    - env.js

## 8. ExternalSecrets

External Secrets Operator is a Kubernetes operator that allows secrets to be synchronised from external providers (AWS Secrets Manager, Azure Key Vault, GCP Secret Manager, HashiCorp Vault, etc.) into native Kubernetes Secrets.

This chart supports separate ExternalSecret configurations for the main application container and the init container. Each section can synchronise multiple secrets from different sources into its own Kubernetes Secret, so application runtime secrets and Flyway secrets can remain isolated.

### 7.1. Basic Configuration

To enable the creation of an ExternalSecret for the main container, set `externalSecrets.app.create: true`:

```yaml
externalSecrets:
  app:
    create: true
    refreshPolicy: Periodic
    refreshInterval: "1h"
    secretStoreRef:
      name: aws-secretsmanager
      kind: SecretStore
    targetSecret:
      name: my-app-secrets  # Name of the K8s Secret that will contain all synced keys
    data:
      - secretKey: DB_PASSWORD
        remoteRef:
          key: /prod/database/credentials
          property: password
      - secretKey: API_KEY
        remoteRef:
          key: /prod/api/credentials
          property: api-key
```

This configuration creates:
- **1 ExternalSecret** with the same name as the microservice
- **1 Kubernetes Secret** (`my-app-secrets`) containing all synced keys

To configure a dedicated ExternalSecret for the init container, use `externalSecrets.flywayInitContainer`:

```yaml
externalSecrets:
  flywayInitContainer:
    create: true
    refreshPolicy: Periodic
    refreshInterval: "30m"
    secretStoreRef:
      name: aws-secretsmanager
      kind: SecretStore
    targetSecret:
      name: my-app-flyway-secrets
    data:
      - secretKey: FLYWAY_USER
        remoteRef:
          key: /prod/database/flyway
          property: username
      - secretKey: FLYWAY_PASSWORD
        remoteRef:
          key: /prod/database/flyway
          property: password
```

If `targetSecret.name` is omitted, the defaults are:
- `externalSecrets.app.targetSecret.name` -> `.Values.name`
- `externalSecrets.flywayInitContainer.targetSecret.name` -> `.Values.name-flyway`

### 7.2. Main Parameters

#### 7.2.1. secretStoreRef

Reference to the SecretStore or ClusterSecretStore to use:

```yaml
secretStoreRef:
  name: aws-secretsmanager  # Name of the SecretStore
  kind: SecretStore         # SecretStore or ClusterSecretStore
```

#### 7.2.2. refreshPolicy and refreshInterval

`refreshPolicy` controls when External Secrets Operator re-reads the external provider. Allowed values:

- `OnChange` (default): sync on creation and whenever the ExternalSecret manifest changes.
- `Periodic`: sync every `refreshInterval`. A `refreshInterval` of `"0"` disables periodic refresh, so set a non-zero value.
- `CreatedOnce`: sync only once, when the ExternalSecret is created.

```yaml
refreshPolicy: Periodic
refreshInterval: "1h"  # Every hour
```

To force a one-off re-sync of an ExternalSecret using `OnChange`, change any of its annotations, e.g.:

```bash
kubectl annotate externalsecret <name> force-sync=$(date +%s) --overwrite
```

#### 7.2.3. targetSecret

Configuration of the destination Kubernetes Secret that will contain all keys:

```yaml
targetSecret:
  name: my-app-secrets     # Name of the K8s Secret
  creationPolicy: Merge    # Owner, Orphan, Merge, None
  deletionPolicy: Retain   # Retain, Delete
```

#### 7.2.4. data

List of individual keys to sync from different sources. All keys are aggregated into a single Secret.
Because the values are then injected with `envFrom`, each `secretKey` must also satisfy the same Kubernetes env var rule: `^[A-Za-z_][A-Za-z0-9_]*$`.

```yaml
data:
  - secretKey: DB_PASSWORD      # Key name in the K8s Secret / env var name
    remoteRef:
      key: /prod/db/creds      # Path in the external provider
      property: password        # Specific property
  - secretKey: API_KEY
    remoteRef:
      key: /prod/api/credentials
      property: api-key
  - secretKey: JWT_SECRET
    remoteRef:
      key: /prod/app/secrets
      property: jwt-secret
```

### 7.3. Template for Transformed Secrets

It is possible to transform the synced data using Go templates:

```yaml
externalSecrets:
  app:
    create: true
    secretStoreRef:
      name: aws-secretsmanager
      kind: SecretStore
    targetSecret:
      name: app-config
    data:
      - secretKey: DB_HOST
        remoteRef:
          key: /prod/db/config
          property: host
      - secretKey: DB_PORT
        remoteRef:
          key: /prod/db/config
          property: port
      - secretKey: DB_USERNAME
        remoteRef:
          key: /prod/db/credentials
          property: username
      - secretKey: DB_PASSWORD
        remoteRef:
          key: /prod/db/credentials
          property: password
      - secretKey: API_KEY
        remoteRef:
          key: /prod/api/credentials
          property: key
      - secretKey: API_SECRET
        remoteRef:
          key: /prod/api/credentials
          property: secret
```

### 7.4. Usage in Deployments

The Secret created by the ExternalSecret is automatically referenced in deployments via `envFrom.secretRef`.

For the main application container:

```yaml
externalSecrets:
  app:
    create: true
    secretStoreRef:
      name: aws-secretsmanager
      kind: SecretStore
    targetSecret:
      name: my-app-secrets
    data:
      - secretKey: DATABASE_PASSWORD
        remoteRef:
          key: /prod/database/credentials
          property: password
      - secretKey: DATABASE_USERNAME
        remoteRef:
          key: /prod/database/credentials
          property: username
      - secretKey: API_KEY
        remoteRef:
          key: /prod/api/credentials
          property: api-key
      - secretKey: JWT_SECRET
        remoteRef:
          key: /prod/app/secrets
          property: jwt-secret
```

For the Flyway init container:

```yaml
externalSecrets:
  flywayInitContainer:
    create: true
    secretStoreRef:
      name: aws-secretsmanager
      kind: SecretStore
    targetSecret:
      name: my-app-flyway-secrets
    data:
      - secretKey: FLYWAY_USER
        remoteRef:
          key: /prod/database/flyway
          property: username
      - secretKey: FLYWAY_PASSWORD
        remoteRef:
          key: /prod/database/flyway
          property: password
```

The generated Deployment imports the full Secret with `envFrom`, so every `secretKey` becomes an environment variable with the same name.

### 7.5. Rollout Annotations

When `deployment.enableRolloutAnnotations` is enabled, deployments are automatically restarted when the ExternalSecret configuration changes. The hash (SHA256) of the ExternalSecret template is computed and inserted as an annotation in the pod template, triggering a rolling restart whenever the ExternalSecrets configuration is modified.

**Automatic workflow:**
1. Modify the `externalSecrets.app` or `externalSecrets.flywayInitContainer` configuration in values (add/modify/remove keys in `data`, change `secretStoreRef`, etc.)
2. Apply the chart update with `helm upgrade`
3. The ExternalSecret template hash changes automatically
4. Pods are automatically restarted and load the new secrets

**Benefits:**
- No manual `version` field to increment
- Automatic rollout every time the ExternalSecrets configuration changes
- The hash is automatically recomputed by Helm

**Note**: Pod restarts occur automatically only when the ExternalSecret configuration in the chart is modified. Values changed in the external provider are synced into the Kubernetes Secret only with `refreshPolicy: Periodic` (see 7.2.2), and since the Secret is consumed as environment variables, pods must be restarted to pick them up.

### 7.6. Aggregating Secrets from Multiple Sources

A key advantage of this implementation is the ability to aggregate secrets from different sources into a single Kubernetes Secret:

```yaml
externalSecrets:
  app:
    create: true
    targetSecret:
      name: aggregated-secrets
    data:
      # Database secrets
      - secretKey: DB_HOST
        remoteRef:
          key: /prod/database/config
          property: host
      - secretKey: DB_PASSWORD
        remoteRef:
          key: /prod/database/credentials
          property: password

      # API secrets
      - secretKey: API_KEY
        remoteRef:
          key: /prod/api/credentials
          property: key

      # Cache secrets
      - secretKey: REDIS_PASSWORD
        remoteRef:
          key: /prod/cache/credentials
          property: password

      # Monitoring secrets
      - secretKey: MONITORING_TOKEN
        remoteRef:
          key: /prod/monitoring/tokens
          property: app-token
```

Result: a single K8s Secret `aggregated-secrets` containing all keys.

### 7.7. Complete Example

See the `microservices/externalsecrets-example/values.yaml` file for a complete configuration example.
