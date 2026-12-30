{
  // Specify Kong admin API service and listener configuration
  admin: {
    http: {
      // Transforms each element using the function f.
      mapParameters(f): { admin+: { http+: { parameters: std.map(f, super.parameters) } } },
      // Default: `8001`
      withContainerPort(containerPort): { admin+: { http+: { containerPort: containerPort } } },
      // Enable plaintext HTTP listen for the admin API Disabling this and using a TLS listen only is recommended for most configuration
      //
      // Default: `false`
      withEnabled(enabled): { admin+: { http+: { enabled: enabled } } },
      // Set a nodePort which is available if service type is NodePort Additional listen parameters, e.g. "reuseport", "backlog=16384"
      withParameters(parameters): { admin+: { http+: { parameters: if std.isArray(v=parameters) then parameters else [parameters] } } },
      // Set a nodePort which is available if service type is NodePort Additional listen parameters, e.g. "reuseport", "backlog=16384"
      //
      // **Note:** This function appends passed data to existing values
      withParametersMixin(parameters): { admin+: { http+: { parameters+: if std.isArray(v=parameters) then parameters else [parameters] } } },
      // Default: `8001`
      withServicePort(servicePort): { admin+: { http+: { servicePort: servicePort } } },
    },
    // Kong admin ingress settings. Useful if you want to expose the Admin API of Kong outside the k8s cluster.
    ingress: {
      // Map of ingress annotations.
      withAnnotations(annotations): { admin+: { ingress+: { annotations: annotations } } },
      // Map of ingress annotations.
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { admin+: { ingress+: { annotations+: annotations } } },
      // Enable/disable exposure using ingress.
      //
      // Default: `false`
      withEnabled(enabled): { admin+: { ingress+: { enabled: enabled } } },
      // TLS secret name. Ingress hostname
      withHostname(hostname): { admin+: { ingress+: { hostname: hostname } } },
      withIngressClassName(ingressClassName): { admin+: { ingress+: { ingressClassName: ingressClassName } } },
      // Ingress path.
      //
      // Default: `"/"`
      withPath(path): { admin+: { ingress+: { path: path } } },
      // Each path in an Ingress is required to have a corresponding path type. (ImplementationSpecific/Exact/Prefix)
      //
      // Default: `"ImplementationSpecific"`
      withPathType(pathType): { admin+: { ingress+: { pathType: pathType } } },
    },
    // Transforms each element using the function f.
    mapIpFamilies(f): { admin+: { ipFamilies: std.map(f, super.ipFamilies) } },
    tls: {
      // Specify the CA certificate to use for TLS verification of the Admin API client by: If both are set, caBundle takes precedence.
      client: {
        // Default: `""`
        withCaBundle(caBundle): { admin+: { tls+: { client+: { caBundle: caBundle } } } },
        // Default: `""`
        withSecretName(secretName): { admin+: { tls+: { client+: { secretName: secretName } } } },
      },
      // Transforms each element using the function f.
      mapParameters(f): { admin+: { tls+: { parameters: std.map(f, super.parameters) } } },
      // Specify the CA certificate to use for TLS verification of the Admin API client by: If both are set, caBundle takes precedence.
      withClient(client): { admin+: { tls+: { client: client } } },
      // Specify the CA certificate to use for TLS verification of the Admin API client by: If both are set, caBundle takes precedence.
      //
      // **Note:** This function merges passed data with existing values
      withClientMixin(client): { admin+: { tls+: { client+: client } } },
      // Default: `8444`
      withContainerPort(containerPort): { admin+: { tls+: { containerPort: containerPort } } },
      // Enable HTTPS listen for the admin API
      //
      // Default: `true`
      withEnabled(enabled): { admin+: { tls+: { enabled: enabled } } },
      // Set a target port for the TLS port in the admin API service, useful when using TLS termination on an ELB. Set a nodePort which is available if service type is NodePort Additional listen parameters, e.g. "reuseport", "backlog=16384"
      withParameters(parameters): { admin+: { tls+: { parameters: if std.isArray(v=parameters) then parameters else [parameters] } } },
      // Set a target port for the TLS port in the admin API service, useful when using TLS termination on an ELB. Set a nodePort which is available if service type is NodePort Additional listen parameters, e.g. "reuseport", "backlog=16384"
      //
      // **Note:** This function appends passed data to existing values
      withParametersMixin(parameters): { admin+: { tls+: { parameters+: if std.isArray(v=parameters) then parameters else [parameters] } } },
      // Default: `8444`
      withServicePort(servicePort): { admin+: { tls+: { servicePort: servicePort } } },
    },
    // To specify annotations or labels for the admin service, add them to the respective "annotations" or "labels" dictionaries below.
    withAnnotations(annotations): { admin+: { annotations: annotations } },
    // To specify annotations or labels for the admin service, add them to the respective "annotations" or "labels" dictionaries below.
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { admin+: { annotations+: annotations } },
    // Enable creating a Kubernetes service for the admin API Disabling this is recommended for most ingress controller configurations Enterprise users that wish to use Kong Manager with the controller should enable this
    //
    // Default: `false`
    withEnabled(enabled): { admin+: { enabled: enabled } },
    withHttp(http): { admin+: { http: http } },
    // **Note:** This function merges passed data with existing values
    withHttpMixin(http): { admin+: { http+: http } },
    // Kong admin ingress settings. Useful if you want to expose the Admin API of Kong outside the k8s cluster.
    withIngress(ingress): { admin+: { ingress: ingress } },
    // Kong admin ingress settings. Useful if you want to expose the Admin API of Kong outside the k8s cluster.
    //
    // **Note:** This function merges passed data with existing values
    withIngressMixin(ingress): { admin+: { ingress+: ingress } },
    withIpFamilies(ipFamilies): { admin+: { ipFamilies: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } },
    // **Note:** This function appends passed data to existing values
    withIpFamiliesMixin(ipFamilies): { admin+: { ipFamilies+: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } },
    withIpFamilyPolicy(ipFamilyPolicy): { admin+: { ipFamilyPolicy: ipFamilyPolicy } },
    withLabels(labels): { admin+: { labels: labels } },
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { admin+: { labels+: labels } },
    withLoadBalancerClass(loadBalancerClass): { admin+: { loadBalancerClass: loadBalancerClass } },
    withTls(tls): { admin+: { tls: tls } },
    // **Note:** This function merges passed data with existing values
    withTlsMixin(tls): { admin+: { tls+: tls } },
    withTrafficDistribution(trafficDistribution): { admin+: { trafficDistribution: trafficDistribution } },
    // Default: `"NodePort"`
    withType(type): { admin+: { type: type } },
  },
  // Enable autoscaling using HorizontalPodAutoscaler When configuring an HPA, you must set resource requests on all containers via "resources" and, if using the controller, "ingressController.resources" in values.yaml
  autoscaling: {
    // Transforms each element using the function f.
    mapMetrics(f): { autoscaling+: { metrics: std.map(f, super.metrics) } },
    // Helpers to construct a single item of `metrics`.
    //
    // Otherwise for clusters that do support autoscaling/v2 or autoscaling/v2beta, use metrics
    metrics: {
      resource: {
        target: {
          // Default: `80`
          withAverageUtilization(averageUtilization): { resource+: { target+: { averageUtilization: averageUtilization } } },
          // Default: `"Utilization"`
          withType(type): { resource+: { target+: { type: type } } },
        },
        // Default: `"cpu"`
        withName(name): { resource+: { name: name } },
        withTarget(target): { resource+: { target: target } },
        // **Note:** This function merges passed data with existing values
        withTargetMixin(target): { resource+: { target+: target } },
      },
      withResource(resource): { resource: resource },
      // **Note:** This function merges passed data with existing values
      withResourceMixin(resource): { resource+: resource },
      // Default: `"Resource"`
      withType(type): { type: type },
    },
    withAnnotations(annotations): { autoscaling+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { autoscaling+: { annotations+: annotations } },
    withBehavior(behavior): { autoscaling+: { behavior: behavior } },
    // **Note:** This function merges passed data with existing values
    withBehaviorMixin(behavior): { autoscaling+: { behavior+: behavior } },
    // Default: `false`
    withEnabled(enabled): { autoscaling+: { enabled: enabled } },
    // Default: `5`
    withMaxReplicas(maxReplicas): { autoscaling+: { maxReplicas: maxReplicas } },
    // Otherwise for clusters that do support autoscaling/v2 or autoscaling/v2beta, use metrics
    withMetrics(metrics): { autoscaling+: { metrics: if std.isArray(v=metrics) then metrics else [metrics] } },
    // Otherwise for clusters that do support autoscaling/v2 or autoscaling/v2beta, use metrics
    //
    // **Note:** This function appends passed data to existing values
    withMetricsMixin(metrics): { autoscaling+: { metrics+: if std.isArray(v=metrics) then metrics else [metrics] } },
    // Default: `2`
    withMinReplicas(minReplicas): { autoscaling+: { minReplicas: minReplicas } },
    // targetCPUUtilizationPercentage only used if the cluster doesn't support autoscaling/v2 or autoscaling/v2beta
    withTargetCPUUtilizationPercentage(targetCPUUtilizationPercentage): { autoscaling+: { targetCPUUtilizationPercentage: targetCPUUtilizationPercentage } },
  },
  certificates: {
    // Set admin.enabled true to issue kong admin api certificate with cert-manager
    admin: {
      // Transforms each element using the function f.
      mapDnsNames(f): { certificates+: { admin+: { dnsNames: std.map(f, super.dnsNames) } } },
      // Default: `""`
      withClusterIssuer(clusterIssuer): { certificates+: { admin+: { clusterIssuer: clusterIssuer } } },
      // Use commonName and dnsNames to set the common name and dns alt names which this certificate is valid for. Wildcard records are supported by the included self-signed issuer.
      //
      // Default: `"kong.example"`
      withCommonName(commonName): { certificates+: { admin+: { commonName: commonName } } },
      // Remove the "[]" and uncomment/change the examples to add SANs
      withDnsNames(dnsNames): { certificates+: { admin+: { dnsNames: if std.isArray(v=dnsNames) then dnsNames else [dnsNames] } } },
      // Remove the "[]" and uncomment/change the examples to add SANs
      //
      // **Note:** This function appends passed data to existing values
      withDnsNamesMixin(dnsNames): { certificates+: { admin+: { dnsNames+: if std.isArray(v=dnsNames) then dnsNames else [dnsNames] } } },
      // Default: `true`
      withEnabled(enabled): { certificates+: { admin+: { enabled: enabled } } },
      // Set `issuer` or `clusterIssuer` to name of alternate cert-manager clusterIssuer to override default self-signed issuer.
      //
      // Default: `""`
      withIssuer(issuer): { certificates+: { admin+: { issuer: issuer } } },
    },
    // Set cluster.enabled true to issue kong hybrid mtls certificate with cert-manager
    cluster: {
      // Transforms each element using the function f.
      mapDnsNames(f): { certificates+: { cluster+: { dnsNames: std.map(f, super.dnsNames) } } },
      // Default: `""`
      withClusterIssuer(clusterIssuer): { certificates+: { cluster+: { clusterIssuer: clusterIssuer } } },
      // Default: `"kong_clustering"`
      withCommonName(commonName): { certificates+: { cluster+: { commonName: commonName } } },
      withDnsNames(dnsNames): { certificates+: { cluster+: { dnsNames: if std.isArray(v=dnsNames) then dnsNames else [dnsNames] } } },
      // **Note:** This function appends passed data to existing values
      withDnsNamesMixin(dnsNames): { certificates+: { cluster+: { dnsNames+: if std.isArray(v=dnsNames) then dnsNames else [dnsNames] } } },
      // Default: `true`
      withEnabled(enabled): { certificates+: { cluster+: { enabled: enabled } } },
      // Issuers used by the control and data plane releases must match for this certificate.
      //
      // Default: `""`
      withIssuer(issuer): { certificates+: { cluster+: { issuer: issuer } } },
    },
    // Set manager.enabled true to issue a dedicated Kong Manager (admin GUI) certificate with cert-manager If disabled, Kong Manager will fall back to using the admin certificate (backward compatible behavior).
    manager: {
      // Transforms each element using the function f.
      mapDnsNames(f): { certificates+: { manager+: { dnsNames: std.map(f, super.dnsNames) } } },
      // Default: `""`
      withClusterIssuer(clusterIssuer): { certificates+: { manager+: { clusterIssuer: clusterIssuer } } },
      // Use commonName and dnsNames to set the common name and dns alt names which this certificate is valid for. Wildcard records are supported by the included self-signed issuer.
      //
      // Default: `"manager.kong.example"`
      withCommonName(commonName): { certificates+: { manager+: { commonName: commonName } } },
      // Remove the "[]" and uncomment/change the examples to add SANs
      withDnsNames(dnsNames): { certificates+: { manager+: { dnsNames: if std.isArray(v=dnsNames) then dnsNames else [dnsNames] } } },
      // Remove the "[]" and uncomment/change the examples to add SANs
      //
      // **Note:** This function appends passed data to existing values
      withDnsNamesMixin(dnsNames): { certificates+: { manager+: { dnsNames+: if std.isArray(v=dnsNames) then dnsNames else [dnsNames] } } },
      // Default: `false`
      withEnabled(enabled): { certificates+: { manager+: { enabled: enabled } } },
      // Set `issuer` or `clusterIssuer` to name of alternate cert-manager issuer to override default
      //
      // Default: `""`
      withIssuer(issuer): { certificates+: { manager+: { issuer: issuer } } },
    },
    // Set portal.enabled to true to issue a developer portal certificate with cert-manager
    portal: {
      // Transforms each element using the function f.
      mapDnsNames(f): { certificates+: { portal+: { dnsNames: std.map(f, super.dnsNames) } } },
      // Default: `""`
      withClusterIssuer(clusterIssuer): { certificates+: { portal+: { clusterIssuer: clusterIssuer } } },
      // Use commonName and dnsNames to set the common name and dns alt names which this certificate is valid for. Wildcard records are supported by the included self-signed issuer.
      //
      // Default: `"developer.example"`
      withCommonName(commonName): { certificates+: { portal+: { commonName: commonName } } },
      // Remove the "{}" and uncomment/change the examples to add SANs
      withDnsNames(dnsNames): { certificates+: { portal+: { dnsNames: if std.isArray(v=dnsNames) then dnsNames else [dnsNames] } } },
      // Remove the "{}" and uncomment/change the examples to add SANs
      //
      // **Note:** This function appends passed data to existing values
      withDnsNamesMixin(dnsNames): { certificates+: { portal+: { dnsNames+: if std.isArray(v=dnsNames) then dnsNames else [dnsNames] } } },
      // Default: `true`
      withEnabled(enabled): { certificates+: { portal+: { enabled: enabled } } },
      // Set `issuer` or `clusterIssuer` to name of alternate cert-manager clusterIssuer to override default self-signed issuer.
      //
      // Default: `""`
      withIssuer(issuer): { certificates+: { portal+: { issuer: issuer } } },
    },
    // Set proxy.enabled to true to issue default kong-proxy certificate with cert-manager
    proxy: {
      // Transforms each element using the function f.
      mapDnsNames(f): { certificates+: { proxy+: { dnsNames: std.map(f, super.dnsNames) } } },
      // Default: `""`
      withClusterIssuer(clusterIssuer): { certificates+: { proxy+: { clusterIssuer: clusterIssuer } } },
      // Use commonName and dnsNames to set the common name and dns alt names which this certificate is valid for. Wildcard records are supported by the included self-signed issuer.
      //
      // Default: `"app.example"`
      withCommonName(commonName): { certificates+: { proxy+: { commonName: commonName } } },
      // Remove the "[]" and uncomment/change the examples to add SANs
      withDnsNames(dnsNames): { certificates+: { proxy+: { dnsNames: if std.isArray(v=dnsNames) then dnsNames else [dnsNames] } } },
      // Remove the "[]" and uncomment/change the examples to add SANs
      //
      // **Note:** This function appends passed data to existing values
      withDnsNamesMixin(dnsNames): { certificates+: { proxy+: { dnsNames+: if std.isArray(v=dnsNames) then dnsNames else [dnsNames] } } },
      // Default: `true`
      withEnabled(enabled): { certificates+: { proxy+: { enabled: enabled } } },
      // Set `issuer` or `clusterIssuer` to name of alternate cert-manager clusterIssuer to override default self-signed issuer.
      //
      // Default: `""`
      withIssuer(issuer): { certificates+: { proxy+: { issuer: issuer } } },
    },
    // Set admin.enabled true to issue kong admin api certificate with cert-manager
    withAdmin(admin): { certificates+: { admin: admin } },
    // Set admin.enabled true to issue kong admin api certificate with cert-manager
    //
    // **Note:** This function merges passed data with existing values
    withAdminMixin(admin): { certificates+: { admin+: admin } },
    // Set cluster.enabled true to issue kong hybrid mtls certificate with cert-manager
    withCluster(cluster): { certificates+: { cluster: cluster } },
    // Default: `""`
    withClusterIssuer(clusterIssuer): { certificates+: { clusterIssuer: clusterIssuer } },
    // Set cluster.enabled true to issue kong hybrid mtls certificate with cert-manager
    //
    // **Note:** This function merges passed data with existing values
    withClusterMixin(cluster): { certificates+: { cluster+: cluster } },
    // Default is 90d days
    //
    // Default: `"2160h0m0s"`
    withDuration(duration): { certificates+: { duration: duration } },
    // Default: `false`
    withEnabled(enabled): { certificates+: { enabled: enabled } },
    // Set either `issuer` or `clusterIssuer` to the name of the desired cert manager issuer If left blank a built in self-signed issuer will be created and utilized
    //
    // Default: `""`
    withIssuer(issuer): { certificates+: { issuer: issuer } },
    // Set `issuerRef` to reference an issuer by name, kind, and group. Use this for external issuers, such as aws-privateca-issuer or google-cas-issuer, whose kinds and API groups differ from the built-in cert-manager `Issuer` and `ClusterIssuer` kinds. When set, `issuerRef` takes precedence over `issuer` and `clusterIssuer`. It can also be set on a per-certificate basis under the `proxy`, `admin`, `manager`, `portal`, and `cluster` sections below.
    withIssuerRef(issuerRef): { certificates+: { issuerRef: issuerRef } },
    // Set `issuerRef` to reference an issuer by name, kind, and group. Use this for external issuers, such as aws-privateca-issuer or google-cas-issuer, whose kinds and API groups differ from the built-in cert-manager `Issuer` and `ClusterIssuer` kinds. When set, `issuerRef` takes precedence over `issuer` and `clusterIssuer`. It can also be set on a per-certificate basis under the `proxy`, `admin`, `manager`, `portal`, and `cluster` sections below.
    //
    // **Note:** This function merges passed data with existing values
    withIssuerRefMixin(issuerRef): { certificates+: { issuerRef+: issuerRef } },
    // Set manager.enabled true to issue a dedicated Kong Manager (admin GUI) certificate with cert-manager If disabled, Kong Manager will fall back to using the admin certificate (backward compatible behavior).
    withManager(manager): { certificates+: { manager: manager } },
    // Set manager.enabled true to issue a dedicated Kong Manager (admin GUI) certificate with cert-manager If disabled, Kong Manager will fall back to using the admin certificate (backward compatible behavior).
    //
    // **Note:** This function merges passed data with existing values
    withManagerMixin(manager): { certificates+: { manager+: manager } },
    // Set portal.enabled to true to issue a developer portal certificate with cert-manager
    withPortal(portal): { certificates+: { portal: portal } },
    // Set portal.enabled to true to issue a developer portal certificate with cert-manager
    //
    // **Note:** This function merges passed data with existing values
    withPortalMixin(portal): { certificates+: { portal+: portal } },
    // Set proxy.enabled to true to issue default kong-proxy certificate with cert-manager
    withProxy(proxy): { certificates+: { proxy: proxy } },
    // Set proxy.enabled to true to issue default kong-proxy certificate with cert-manager
    //
    // **Note:** This function merges passed data with existing values
    withProxyMixin(proxy): { certificates+: { proxy+: proxy } },
    // Set the certificate timers or leave on the default value Default is 15 days
    //
    // Default: `"360h0m0s"`
    withRenewBefore(renewBefore): { certificates+: { renewBefore: renewBefore } },
  },
  // The cluster service cannot be exposed through an Ingress, as it must perform TLS client validation directly and is not compatible with TLS-terminating proxies. If you need to expose it externally, you must use "type: LoadBalancer" and use a TCP-only load balancer (check your Kubernetes provider's documentation, as the configuration required for this varies).
  cluster: {
    // Kong cluster ingress settings. Useful if you want to split CP and DP in different clusters.
    ingress: {
      // Map of ingress annotations.
      withAnnotations(annotations): { cluster+: { ingress+: { annotations: annotations } } },
      // Map of ingress annotations.
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { cluster+: { ingress+: { annotations+: annotations } } },
      // Enable/disable exposure using ingress.
      //
      // Default: `false`
      withEnabled(enabled): { cluster+: { ingress+: { enabled: enabled } } },
      // TLS secret name. Ingress hostname
      withHostname(hostname): { cluster+: { ingress+: { hostname: hostname } } },
      withIngressClassName(ingressClassName): { cluster+: { ingress+: { ingressClassName: ingressClassName } } },
      // Ingress path.
      //
      // Default: `"/"`
      withPath(path): { cluster+: { ingress+: { path: path } } },
      // Each path in an Ingress is required to have a corresponding path type. (ImplementationSpecific/Exact/Prefix)
      //
      // Default: `"ImplementationSpecific"`
      withPathType(pathType): { cluster+: { ingress+: { pathType: pathType } } },
    },
    // Transforms each element using the function f.
    mapIpFamilies(f): { cluster+: { ipFamilies: std.map(f, super.ipFamilies) } },
    tls: {
      // Transforms each element using the function f.
      mapParameters(f): { cluster+: { tls+: { parameters: std.map(f, super.parameters) } } },
      // Default: `8005`
      withContainerPort(containerPort): { cluster+: { tls+: { containerPort: containerPort } } },
      // Default: `false`
      withEnabled(enabled): { cluster+: { tls+: { enabled: enabled } } },
      withParameters(parameters): { cluster+: { tls+: { parameters: if std.isArray(v=parameters) then parameters else [parameters] } } },
      // **Note:** This function appends passed data to existing values
      withParametersMixin(parameters): { cluster+: { tls+: { parameters+: if std.isArray(v=parameters) then parameters else [parameters] } } },
      // Default: `8005`
      withServicePort(servicePort): { cluster+: { tls+: { servicePort: servicePort } } },
    },
    // To specify annotations or labels for the cluster service, add them to the respective "annotations" or "labels" dictionaries below.
    withAnnotations(annotations): { cluster+: { annotations: annotations } },
    // To specify annotations or labels for the cluster service, add them to the respective "annotations" or "labels" dictionaries below.
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { cluster+: { annotations+: annotations } },
    // Default: `false`
    withEnabled(enabled): { cluster+: { enabled: enabled } },
    // Kong cluster ingress settings. Useful if you want to split CP and DP in different clusters.
    withIngress(ingress): { cluster+: { ingress: ingress } },
    // Kong cluster ingress settings. Useful if you want to split CP and DP in different clusters.
    //
    // **Note:** This function merges passed data with existing values
    withIngressMixin(ingress): { cluster+: { ingress+: ingress } },
    withIpFamilies(ipFamilies): { cluster+: { ipFamilies: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } },
    // **Note:** This function appends passed data to existing values
    withIpFamiliesMixin(ipFamilies): { cluster+: { ipFamilies+: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } },
    withIpFamilyPolicy(ipFamilyPolicy): { cluster+: { ipFamilyPolicy: ipFamilyPolicy } },
    withLabels(labels): { cluster+: { labels: labels } },
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { cluster+: { labels+: labels } },
    withLoadBalancerClass(loadBalancerClass): { cluster+: { loadBalancerClass: loadBalancerClass } },
    withTls(tls): { cluster+: { tls: tls } },
    // **Note:** This function merges passed data with existing values
    withTlsMixin(tls): { cluster+: { tls+: tls } },
    withTrafficDistribution(trafficDistribution): { cluster+: { trafficDistribution: trafficDistribution } },
    // Default: `"ClusterIP"`
    withType(type): { cluster+: { type: type } },
  },
  clustertelemetry: {
    // Kong clustertelemetry ingress settings. Useful if you want to split CP and DP in different clusters.
    ingress: {
      // Map of ingress annotations.
      withAnnotations(annotations): { clustertelemetry+: { ingress+: { annotations: annotations } } },
      // Map of ingress annotations.
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { clustertelemetry+: { ingress+: { annotations+: annotations } } },
      // Enable/disable exposure using ingress.
      //
      // Default: `false`
      withEnabled(enabled): { clustertelemetry+: { ingress+: { enabled: enabled } } },
      // TLS secret name. Ingress hostname
      withHostname(hostname): { clustertelemetry+: { ingress+: { hostname: hostname } } },
      withIngressClassName(ingressClassName): { clustertelemetry+: { ingress+: { ingressClassName: ingressClassName } } },
      // Ingress path.
      //
      // Default: `"/"`
      withPath(path): { clustertelemetry+: { ingress+: { path: path } } },
      // Each path in an Ingress is required to have a corresponding path type. (ImplementationSpecific/Exact/Prefix)
      //
      // Default: `"ImplementationSpecific"`
      withPathType(pathType): { clustertelemetry+: { ingress+: { pathType: pathType } } },
    },
    // Transforms each element using the function f.
    mapIpFamilies(f): { clustertelemetry+: { ipFamilies: std.map(f, super.ipFamilies) } },
    tls: {
      // Transforms each element using the function f.
      mapParameters(f): { clustertelemetry+: { tls+: { parameters: std.map(f, super.parameters) } } },
      // Default: `8006`
      withContainerPort(containerPort): { clustertelemetry+: { tls+: { containerPort: containerPort } } },
      // Default: `false`
      withEnabled(enabled): { clustertelemetry+: { tls+: { enabled: enabled } } },
      withParameters(parameters): { clustertelemetry+: { tls+: { parameters: if std.isArray(v=parameters) then parameters else [parameters] } } },
      // **Note:** This function appends passed data to existing values
      withParametersMixin(parameters): { clustertelemetry+: { tls+: { parameters+: if std.isArray(v=parameters) then parameters else [parameters] } } },
      // Default: `8006`
      withServicePort(servicePort): { clustertelemetry+: { tls+: { servicePort: servicePort } } },
    },
    // To specify annotations or labels for the cluster telemetry service, add them to the respective "annotations" or "labels" dictionaries below.
    withAnnotations(annotations): { clustertelemetry+: { annotations: annotations } },
    // To specify annotations or labels for the cluster telemetry service, add them to the respective "annotations" or "labels" dictionaries below.
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { clustertelemetry+: { annotations+: annotations } },
    // Default: `false`
    withEnabled(enabled): { clustertelemetry+: { enabled: enabled } },
    // Kong clustertelemetry ingress settings. Useful if you want to split CP and DP in different clusters.
    withIngress(ingress): { clustertelemetry+: { ingress: ingress } },
    // Kong clustertelemetry ingress settings. Useful if you want to split CP and DP in different clusters.
    //
    // **Note:** This function merges passed data with existing values
    withIngressMixin(ingress): { clustertelemetry+: { ingress+: ingress } },
    withIpFamilies(ipFamilies): { clustertelemetry+: { ipFamilies: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } },
    // **Note:** This function appends passed data to existing values
    withIpFamiliesMixin(ipFamilies): { clustertelemetry+: { ipFamilies+: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } },
    withIpFamilyPolicy(ipFamilyPolicy): { clustertelemetry+: { ipFamilyPolicy: ipFamilyPolicy } },
    withLabels(labels): { clustertelemetry+: { labels: labels } },
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { clustertelemetry+: { labels+: labels } },
    withLoadBalancerClass(loadBalancerClass): { clustertelemetry+: { loadBalancerClass: loadBalancerClass } },
    withTls(tls): { clustertelemetry+: { tls: tls } },
    // **Note:** This function merges passed data with existing values
    withTlsMixin(tls): { clustertelemetry+: { tls+: tls } },
    withTrafficDistribution(trafficDistribution): { clustertelemetry+: { trafficDistribution: trafficDistribution } },
    // Default: `"ClusterIP"`
    withType(type): { clustertelemetry+: { type: type } },
  },
  // securityContext for containers. Set containerSecurityContext.enabled=false for OpenShift, where the platform automatically assigns UIDs/GIDs via Security Context Constraints (SCC).
  containerSecurityContext: {
    capabilities: {
      // Transforms each element using the function f.
      mapDrop(f): { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } },
      withDrop(drop): { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } },
      // **Note:** This function appends passed data to existing values
      withDropMixin(drop): { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } },
    },
    seccompProfile: {
      // Default: `"RuntimeDefault"`
      withType(type): { containerSecurityContext+: { seccompProfile+: { type: type } } },
    },
    // Default: `false`
    withAllowPrivilegeEscalation(allowPrivilegeEscalation): { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } },
    withCapabilities(capabilities): { containerSecurityContext+: { capabilities: capabilities } },
    // **Note:** This function merges passed data with existing values
    withCapabilitiesMixin(capabilities): { containerSecurityContext+: { capabilities+: capabilities } },
    // Default: `true`
    withEnabled(enabled): { containerSecurityContext+: { enabled: enabled } },
    // Default: `true`
    withReadOnlyRootFilesystem(readOnlyRootFilesystem): { containerSecurityContext+: { readOnlyRootFilesystem: readOnlyRootFilesystem } },
    // Default: `1000`
    withRunAsGroup(runAsGroup): { containerSecurityContext+: { runAsGroup: runAsGroup } },
    // Default: `true`
    withRunAsNonRoot(runAsNonRoot): { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } },
    // Default: `1000`
    withRunAsUser(runAsUser): { containerSecurityContext+: { runAsUser: runAsUser } },
    withSeccompProfile(seccompProfile): { containerSecurityContext+: { seccompProfile: seccompProfile } },
    // **Note:** This function merges passed data with existing values
    withSeccompProfileMixin(seccompProfile): { containerSecurityContext+: { seccompProfile+: seccompProfile } },
  },
  // Kong's configuration for DB-less mode and not as an Ingress Controller.
  dblessConfig: {
    // Or the configuration is passed in full-text below
    //
    // Default: `""`
    withConfig(config): { dblessConfig+: { config: config } },
    // Either Kong's configuration is managed from an existing ConfigMap (with Key: kong.yml)
    //
    // Default: `""`
    withConfigMap(configMap): { dblessConfig+: { configMap: configMap } },
    // Or Kong's configuration is managed from an existing Secret (with Key: kong.yml)
    //
    // Default: `""`
    withSecret(secret): { dblessConfig+: { secret: secret } },
  },
  deployment: {
    kong: {
      // Control which predefined kong initContainers are enabled.
      initContainers: {
        // Enable the init container which clears the stale PIDs from Kong's prefix directory.
        clearStalePid: {
          // Transforms each element using the function f.
          mapCommand(f): { deployment+: { kong+: { initContainers+: { clearStalePid+: { command: std.map(f, super.command) } } } } },
          withCommand(command): { deployment+: { kong+: { initContainers+: { clearStalePid+: { command: if std.isArray(v=command) then command else [command] } } } } },
          // **Note:** This function appends passed data to existing values
          withCommandMixin(command): { deployment+: { kong+: { initContainers+: { clearStalePid+: { command+: if std.isArray(v=command) then command else [command] } } } } },
          // Default: `true`
          withEnabled(enabled): { deployment+: { kong+: { initContainers+: { clearStalePid+: { enabled: enabled } } } } },
          // Image used by the clear-stale-pid init container. Defaults to the Kong image when unset.
          withImage(image): { deployment+: { kong+: { initContainers+: { clearStalePid+: { image: image } } } } },
          // Image used by the clear-stale-pid init container. Defaults to the Kong image when unset.
          //
          // **Note:** This function merges passed data with existing values
          withImageMixin(image): { deployment+: { kong+: { initContainers+: { clearStalePid+: { image+: image } } } } },
        },
        // Enable the init container which clears the stale PIDs from Kong's prefix directory.
        withClearStalePid(clearStalePid): { deployment+: { kong+: { initContainers+: { clearStalePid: clearStalePid } } } },
        // Enable the init container which clears the stale PIDs from Kong's prefix directory.
        //
        // **Note:** This function merges passed data with existing values
        withClearStalePidMixin(clearStalePid): { deployment+: { kong+: { initContainers+: { clearStalePid+: clearStalePid } } } },
      },
      // Enable or disable Kong itself Setting this to false with ingressController.enabled=true will create a controller-only release.
      //
      // Default: `true`
      withEnabled(enabled): { deployment+: { kong+: { enabled: enabled } } },
      // Control which predefined kong initContainers are enabled.
      withInitContainers(initContainers): { deployment+: { kong+: { initContainers: initContainers } } },
      // Control which predefined kong initContainers are enabled.
      //
      // **Note:** This function merges passed data with existing values
      withInitContainersMixin(initContainers): { deployment+: { kong+: { initContainers+: initContainers } } },
    },
    // kong_prefix empty dir size
    prefixDir: {
      // Default: `"256Mi"`
      withSizeLimit(sizeLimit): { deployment+: { prefixDir+: { sizeLimit: sizeLimit } } },
    },
    // Minimum number of seconds for which a newly created pod should be ready without any of its container crashing, for it to be considered available. Specify the service account to create and to be assigned to the deployment / daemonset and for the migrations
    serviceAccount: {
      // Automount the service account token. By default, this is disabled, and the token is only mounted on the controller container. Some sidecars require enabling this. Note that enabling this exposes Kubernetes credentials to Kong Lua code, increasing potential attack surface.
      //
      // Default: `false`
      withAutomountServiceAccountToken(automountServiceAccountToken): { deployment+: { serviceAccount+: { automountServiceAccountToken: automountServiceAccountToken } } },
      // Default: `true`
      withCreate(create): { deployment+: { serviceAccount+: { create: create } } },
    },
    // Define any volumes and mounts you want present in the Kong proxy container
    test: {
      // Enable creation of test resources for use with "helm test"
      //
      // Default: `false`
      withEnabled(enabled): { deployment+: { test+: { enabled: enabled } } },
    },
    // tmp empty dir size
    tmpDir: {
      // Default: `"1Gi"`
      withSizeLimit(sizeLimit): { deployment+: { tmpDir+: { sizeLimit: sizeLimit } } },
    },
    // Use a DaemonSet controller instead of a Deployment controller
    //
    // Default: `false`
    withDaemonset(daemonset): { deployment+: { daemonset: daemonset } },
    // Default: `false`
    withHostNetwork(hostNetwork): { deployment+: { hostNetwork: hostNetwork } },
    // Set the Deployment's spec.template.hostname field. This propagates to Kong API endpoints that report the hostname, such as the admin API root and hybrid mode /clustering/data-planes endpoint
    //
    // Default: `""`
    withHostname(hostname): { deployment+: { hostname: hostname } },
    withKong(kong): { deployment+: { kong: kong } },
    // **Note:** This function merges passed data with existing values
    withKongMixin(kong): { deployment+: { kong+: kong } },
    // kong_prefix empty dir size
    withPrefixDir(prefixDir): { deployment+: { prefixDir: prefixDir } },
    // kong_prefix empty dir size
    //
    // **Note:** This function merges passed data with existing values
    withPrefixDirMixin(prefixDir): { deployment+: { prefixDir+: prefixDir } },
    // The number of old `ReplicaSet`s to retain.
    //
    // Default: `10`
    withRevisionHistoryLimit(revisionHistoryLimit): { deployment+: { revisionHistoryLimit: revisionHistoryLimit } },
    // Minimum number of seconds for which a newly created pod should be ready without any of its container crashing, for it to be considered available. Specify the service account to create and to be assigned to the deployment / daemonset and for the migrations
    withServiceAccount(serviceAccount): { deployment+: { serviceAccount: serviceAccount } },
    // Minimum number of seconds for which a newly created pod should be ready without any of its container crashing, for it to be considered available. Specify the service account to create and to be assigned to the deployment / daemonset and for the migrations
    //
    // **Note:** This function merges passed data with existing values
    withServiceAccountMixin(serviceAccount): { deployment+: { serviceAccount+: serviceAccount } },
    // Define any volumes and mounts you want present in the Kong proxy container
    withTest(test): { deployment+: { test: test } },
    // Define any volumes and mounts you want present in the Kong proxy container
    //
    // **Note:** This function merges passed data with existing values
    withTestMixin(test): { deployment+: { test+: test } },
    // tmp empty dir size
    withTmpDir(tmpDir): { deployment+: { tmpDir: tmpDir } },
    // tmp empty dir size
    //
    // **Note:** This function merges passed data with existing values
    withTmpDirMixin(tmpDir): { deployment+: { tmpDir+: tmpDir } },
  },
  // Toggle Kong Enterprise features on or off RBAC and SMTP configuration have additional options that must all be set together Other settings should be added to the "env" settings below
  enterprise: {
    portal: {
      // Default: `false`
      withEnabled(enabled): { enterprise+: { portal+: { enabled: enabled } } },
    },
    rbac: {
      // Default: `"basic-auth"`
      withAdminGuiAuth(adminGuiAuth): { enterprise+: { rbac+: { admin_gui_auth: adminGuiAuth } } },
      // If admin_gui_auth is not set to basic-auth, provide a secret name which has an admin_gui_auth_conf key containing the plugin config JSON
      //
      // Default: `"CHANGEME-admin-gui-auth-conf-secret"`
      withAdminGuiAuthConfSecret(adminGuiAuthConfSecret): { enterprise+: { rbac+: { admin_gui_auth_conf_secret: adminGuiAuthConfSecret } } },
      // Default: `false`
      withEnabled(enabled): { enterprise+: { rbac+: { enabled: enabled } } },
      // If RBAC is enabled, this Secret must contain an admin_gui_session_conf key The key value must be a secret configuration, following the example at https://docs.konghq.com/enterprise/latest/kong-manager/authentication/sessions If using 3.6+ and OIDC, session configuration is instead handled in the auth configuration, and this field can be left empty.
      //
      // Default: `"kong-session-config"`
      withSessionConfSecret(sessionConfSecret): { enterprise+: { rbac+: { session_conf_secret: sessionConfSecret } } },
    },
    // For configuring emails and SMTP, please read through: https://docs.konghq.com/enterprise/latest/developer-portal/configuration/smtp https://docs.konghq.com/enterprise/latest/kong-manager/networking/email
    smtp: {
      auth: {
        // Default: `"CHANGEME-smtp-password"`
        withSmtpPasswordSecret(smtpPasswordSecret): { enterprise+: { smtp+: { auth+: { smtp_password_secret: smtpPasswordSecret } } } },
        // If your SMTP server does not require authentication, this section can be left as-is. If smtp_username is set to anything other than an empty string, you must create a Secret with an smtp_password key containing your SMTP password and specify its name here.
        //
        // Default: `""`
        withSmtpUsername(smtpUsername): { enterprise+: { smtp+: { auth+: { smtp_username: smtpUsername } } } },
      },
      // Default: `"none@example.com"`
      withAdminEmailsFrom(adminEmailsFrom): { enterprise+: { smtp+: { admin_emails_from: adminEmailsFrom } } },
      // Default: `"none@example.com"`
      withAdminEmailsReplyTo(adminEmailsReplyTo): { enterprise+: { smtp+: { admin_emails_reply_to: adminEmailsReplyTo } } },
      withAuth(auth): { enterprise+: { smtp+: { auth: auth } } },
      // **Note:** This function merges passed data with existing values
      withAuthMixin(auth): { enterprise+: { smtp+: { auth+: auth } } },
      // Default: `false`
      withEnabled(enabled): { enterprise+: { smtp+: { enabled: enabled } } },
      // Default: `"none@example.com"`
      withPortalEmailsFrom(portalEmailsFrom): { enterprise+: { smtp+: { portal_emails_from: portalEmailsFrom } } },
      // Default: `"none@example.com"`
      withPortalEmailsReplyTo(portalEmailsReplyTo): { enterprise+: { smtp+: { portal_emails_reply_to: portalEmailsReplyTo } } },
      // Default: `"none@example.com"`
      withSmtpAdminEmails(smtpAdminEmails): { enterprise+: { smtp+: { smtp_admin_emails: smtpAdminEmails } } },
      // Default: `""`
      withSmtpAuthType(smtpAuthType): { enterprise+: { smtp+: { smtp_auth_type: smtpAuthType } } },
      // Default: `"smtp.example.com"`
      withSmtpHost(smtpHost): { enterprise+: { smtp+: { smtp_host: smtpHost } } },
      // Default: `587`
      withSmtpPort(smtpPort): { enterprise+: { smtp+: { smtp_port: smtpPort } } },
      // Default: `"nil"`
      withSmtpSsl(smtpSsl): { enterprise+: { smtp+: { smtp_ssl: smtpSsl } } },
      // Default: `true`
      withSmtpStarttls(smtpStarttls): { enterprise+: { smtp+: { smtp_starttls: smtpStarttls } } },
    },
    // Kong Enterprise license secret name This secret must contain a single 'license' key, containing your base64-encoded license data The license secret is required to unlock all Enterprise features. If you omit it, Kong will run in free mode, with some Enterprise features disabled.
    vitals: {
      // Default: `true`
      withEnabled(enabled): { enterprise+: { vitals+: { enabled: enabled } } },
    },
    // Default: `false`
    withEnabled(enabled): { enterprise+: { enabled: enabled } },
    withPortal(portal): { enterprise+: { portal: portal } },
    // **Note:** This function merges passed data with existing values
    withPortalMixin(portal): { enterprise+: { portal+: portal } },
    withRbac(rbac): { enterprise+: { rbac: rbac } },
    // **Note:** This function merges passed data with existing values
    withRbacMixin(rbac): { enterprise+: { rbac+: rbac } },
    // For configuring emails and SMTP, please read through: https://docs.konghq.com/enterprise/latest/developer-portal/configuration/smtp https://docs.konghq.com/enterprise/latest/kong-manager/networking/email
    withSmtp(smtp): { enterprise+: { smtp: smtp } },
    // For configuring emails and SMTP, please read through: https://docs.konghq.com/enterprise/latest/developer-portal/configuration/smtp https://docs.konghq.com/enterprise/latest/kong-manager/networking/email
    //
    // **Note:** This function merges passed data with existing values
    withSmtpMixin(smtp): { enterprise+: { smtp+: smtp } },
    // Kong Enterprise license secret name This secret must contain a single 'license' key, containing your base64-encoded license data The license secret is required to unlock all Enterprise features. If you omit it, Kong will run in free mode, with some Enterprise features disabled.
    withVitals(vitals): { enterprise+: { vitals: vitals } },
    // Kong Enterprise license secret name This secret must contain a single 'license' key, containing your base64-encoded license data The license secret is required to unlock all Enterprise features. If you omit it, Kong will run in free mode, with some Enterprise features disabled.
    //
    // **Note:** This function merges passed data with existing values
    withVitalsMixin(vitals): { enterprise+: { vitals+: vitals } },
  },
  // Specify Kong configuration This chart takes all entries defined under `.env` and transforms them into into `KONG_*` environment variables for Kong containers. Their names here should match the names used in https://github.com/Kong/kong/blob/master/kong.conf.default See https://docs.konghq.com/latest/configuration also for additional details Values here take precedence over values from other sections of values.yaml, e.g. setting pg_user here will override the value normally set when postgresql.enabled is set below. In general, you should not set values here if they are set elsewhere.
  env: {
    // Default: `"/dev/stdout"`
    withAdminAccessLog(adminAccessLog): { env+: { admin_access_log: adminAccessLog } },
    // Default: `"/dev/stderr"`
    withAdminErrorLog(adminErrorLog): { env+: { admin_error_log: adminErrorLog } },
    // Default: `"/dev/stdout"`
    withAdminGuiAccessLog(adminGuiAccessLog): { env+: { admin_gui_access_log: adminGuiAccessLog } },
    // Default: `"/dev/stderr"`
    withAdminGuiErrorLog(adminGuiErrorLog): { env+: { admin_gui_error_log: adminGuiErrorLog } },
    // Default: `"off"`
    withDatabase(database): { env+: { database: database } },
    // Default: `"2"`
    withNginxWorkerProcesses(nginxWorkerProcesses): { env+: { nginx_worker_processes: nginxWorkerProcesses } },
    // Default: `"/dev/stdout"`
    withPortalApiAccessLog(portalApiAccessLog): { env+: { portal_api_access_log: portalApiAccessLog } },
    // Default: `"/dev/stderr"`
    withPortalApiErrorLog(portalApiErrorLog): { env+: { portal_api_error_log: portalApiErrorLog } },
    // Default: `"/kong_prefix/"`
    withPrefix(prefix): { env+: { prefix: prefix } },
    // Default: `"/dev/stdout"`
    withProxyAccessLog(proxyAccessLog): { env+: { proxy_access_log: proxyAccessLog } },
    // Default: `"/dev/stderr"`
    withProxyErrorLog(proxyErrorLog): { env+: { proxy_error_log: proxyErrorLog } },
    // the chart uses the traditional router (for Kong 3.x+) because the ingress controller generates traditional routes. if you do not use the controller, you may set this to "traditional_compatible" or "expressions" to use the new DSL-based router
    //
    // Default: `"traditional"`
    withRouterFlavor(routerFlavor): { env+: { router_flavor: routerFlavor } },
  },
  // Google Cloud Marketplace consumption tracking. When enabled (or auto-detected on a GKE/GCP cluster), the goog-partner-solution label required by Google Cloud Marketplace metering is added to Kong Pod templates. Set to true/false to force behavior; leave unset (null) to auto-detect GKE by listing cluster Nodes.
  gcp: {
    marketplace: {
      withEnabled(enabled): { gcp+: { marketplace+: { enabled: enabled } } },
    },
    withMarketplace(marketplace): { gcp+: { marketplace: marketplace } },
    // **Note:** This function merges passed data with existing values
    withMarketplaceMixin(marketplace): { gcp+: { marketplace+: marketplace } },
  },
  // Specify Kong's Docker image and repository details here
  image: {
    // Specify a semver version if your image tag is not one (e.g. "nightly")
    withEffectiveSemver(effectiveSemver): { image+: { effectiveSemver: effectiveSemver } },
    // Default: `"IfNotPresent"`
    withPullPolicy(pullPolicy): { image+: { pullPolicy: pullPolicy } },
    // Default: `"kong"`
    withRepository(repository): { image+: { repository: repository } },
    // Default: `"3.9"`
    withTag(tag): { image+: { tag: tag } },
  },
  // Kong Ingress Controller's primary purpose is to satisfy Ingress resources created in k8s. It uses CRDs for more fine grained control over routing and for Kong specific configuration.
  ingressController: {
    adminApi: {
      tls: {
        client: {
          // CA TLS certificate/key pair secret name that the client TLS certificate is signed by. If certProvided is set to false, it is optional (can be specified though if you want to force Helm to use a specific secret name).
          //
          // Default: `""`
          withCaSecretName(caSecretName): { ingressController+: { adminApi+: { tls+: { client+: { caSecretName: caSecretName } } } } },
          // If set to false, Helm will generate certificates for you. If set to true, you are expected to provide your own secret (see secretName, caSecretName).
          //
          // Default: `false`
          withCertProvided(certProvided): { ingressController+: { adminApi+: { tls+: { client+: { certProvided: certProvided } } } } },
          // Enable TLS client authentication for the Admin API.
          //
          // Default: `false`
          withEnabled(enabled): { ingressController+: { adminApi+: { tls+: { client+: { enabled: enabled } } } } },
          // Client TLS certificate/key pair secret name that Ingress Controller will use to authenticate with Kong Admin API. If certProvided is set to false, it is optional (can be specified though if you want to force Helm to use a specific secret name).
          //
          // Default: `""`
          withSecretName(secretName): { ingressController+: { adminApi+: { tls+: { client+: { secretName: secretName } } } } },
        },
        withClient(client): { ingressController+: { adminApi+: { tls+: { client: client } } } },
        // **Note:** This function merges passed data with existing values
        withClientMixin(client): { ingressController+: { adminApi+: { tls+: { client+: client } } } },
      },
      withTls(tls): { ingressController+: { adminApi+: { tls: tls } } },
      // **Note:** This function merges passed data with existing values
      withTlsMixin(tls): { ingressController+: { adminApi+: { tls+: tls } } },
    },
    admissionWebhook: {
      certificate: {
        // Default: `false`
        withProvided(provided): { ingressController+: { admissionWebhook+: { certificate+: { provided: provided } } } },
      },
      // objectSelector specifies label selectors applied to all admission webhooks. For the secrets webhooks (credentials and plugins), chart-required expressions (e.g. credential type filtering, konnect exclusion) are always included in addition to any expressions you specify here. This is useful for scoping webhooks per Kong instance in multi-instance clusters.
      objectSelector: {
        // Transforms each element using the function f.
        mapMatchExpressions(f): { ingressController+: { admissionWebhook+: { objectSelector+: { matchExpressions: std.map(f, super.matchExpressions) } } } },
        // Helpers to construct a single item of `matchExpressions`.
        matchExpressions: {
          // Transforms each element using the function f.
          mapValues(f): { values: std.map(f, super.values) },
          // Default: `"owner"`
          withKey(key): { key: key },
          // Default: `"NotIn"`
          withOperator(operator): { operator: operator },
          withValues(values): { values: if std.isArray(v=values) then values else [values] },
          // **Note:** This function appends passed data to existing values
          withValuesMixin(values): { values+: if std.isArray(v=values) then values else [values] },
        },
        withMatchExpressions(matchExpressions): { ingressController+: { admissionWebhook+: { objectSelector+: { matchExpressions: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] } } } },
        // **Note:** This function appends passed data to existing values
        withMatchExpressionsMixin(matchExpressions): { ingressController+: { admissionWebhook+: { objectSelector+: { matchExpressions+: if std.isArray(v=matchExpressions) then matchExpressions else [matchExpressions] } } } },
      },
      // Specifiy the secretName when the certificate is provided via a TLS secret Specifiy the CA bundle of the provided certificate. This is a PEM encoded CA bundle which will be used to validate the webhook certificate. If unspecified, system trust roots on the apiserver are used. | Add the CA bundle content here.
      service: {
        // Specify custom labels for the validation webhook service.
        withLabels(labels): { ingressController+: { admissionWebhook+: { service+: { labels: labels } } } },
        // Specify custom labels for the validation webhook service.
        //
        // **Note:** This function merges passed data with existing values
        withLabelsMixin(labels): { ingressController+: { admissionWebhook+: { service+: { labels+: labels } } } },
      },
      withCertificate(certificate): { ingressController+: { admissionWebhook+: { certificate: certificate } } },
      // **Note:** This function merges passed data with existing values
      withCertificateMixin(certificate): { ingressController+: { admissionWebhook+: { certificate+: certificate } } },
      // Default: `true`
      withEnabled(enabled): { ingressController+: { admissionWebhook+: { enabled: enabled } } },
      // Default: `"Ignore"`
      withFailurePolicy(failurePolicy): { ingressController+: { admissionWebhook+: { failurePolicy: failurePolicy } } },
      // Limit the `secrets.plugins.validation.ingress-controller.konghq.com` webhook to only Secrets with the appropriate KIC "konghq.com/validate" label.
      //
      // Default: `false`
      withFilterSecrets(filterSecrets): { ingressController+: { admissionWebhook+: { filterSecrets: filterSecrets } } },
      // Default: `"Equivalent"`
      withMatchPolicy(matchPolicy): { ingressController+: { admissionWebhook+: { matchPolicy: matchPolicy } } },
      // namespaceSelector specifies namespaces in which the resources are validated by the `*.validations.kong.konghq.com` webhooks. For example, the `kube-system` namespace contains objects created by the Kubernetes system, like `kube-dns` service. You can exclude the kube-system namespace from being intercepted using below namespaceSelector:
      withNamespaceSelector(namespaceSelector): { ingressController+: { admissionWebhook+: { namespaceSelector: namespaceSelector } } },
      // namespaceSelector specifies namespaces in which the resources are validated by the `*.validations.kong.konghq.com` webhooks. For example, the `kube-system` namespace contains objects created by the Kubernetes system, like `kube-dns` service. You can exclude the kube-system namespace from being intercepted using below namespaceSelector:
      //
      // **Note:** This function merges passed data with existing values
      withNamespaceSelectorMixin(namespaceSelector): { ingressController+: { admissionWebhook+: { namespaceSelector+: namespaceSelector } } },
      // objectSelector specifies label selectors applied to all admission webhooks. For the secrets webhooks (credentials and plugins), chart-required expressions (e.g. credential type filtering, konnect exclusion) are always included in addition to any expressions you specify here. This is useful for scoping webhooks per Kong instance in multi-instance clusters.
      withObjectSelector(objectSelector): { ingressController+: { admissionWebhook+: { objectSelector: objectSelector } } },
      // objectSelector specifies label selectors applied to all admission webhooks. For the secrets webhooks (credentials and plugins), chart-required expressions (e.g. credential type filtering, konnect exclusion) are always included in addition to any expressions you specify here. This is useful for scoping webhooks per Kong instance in multi-instance clusters.
      //
      // **Note:** This function merges passed data with existing values
      withObjectSelectorMixin(objectSelector): { ingressController+: { admissionWebhook+: { objectSelector+: objectSelector } } },
      // Default: `8080`
      withPort(port): { ingressController+: { admissionWebhook+: { port: port } } },
      // Specifiy the secretName when the certificate is provided via a TLS secret Specifiy the CA bundle of the provided certificate. This is a PEM encoded CA bundle which will be used to validate the webhook certificate. If unspecified, system trust roots on the apiserver are used. | Add the CA bundle content here.
      withService(service): { ingressController+: { admissionWebhook+: { service: service } } },
      // Specifiy the secretName when the certificate is provided via a TLS secret Specifiy the CA bundle of the provided certificate. This is a PEM encoded CA bundle which will be used to validate the webhook certificate. If unspecified, system trust roots on the apiserver are used. | Add the CA bundle content here.
      //
      // **Note:** This function merges passed data with existing values
      withServiceMixin(service): { ingressController+: { admissionWebhook+: { service+: service } } },
    },
    // Specify Kong Ingress Controller configuration via environment variables
    env: {
      // The controller disables TLS verification by default because Kong generates self-signed certificates by default. Set this to false once you have installed CA-signed certificates.
      //
      // Default: `true`
      withKongAdminTlsSkipVerify(kongAdminTlsSkipVerify): { ingressController+: { env+: { kong_admin_tls_skip_verify: kongAdminTlsSkipVerify } } },
    },
    gatewayDiscovery: {
      adminApiService: {
        // Default: `""`
        withName(name): { ingressController+: { gatewayDiscovery+: { adminApiService+: { name: name } } } },
        // Default: `""`
        withNamespace(namespace): { ingressController+: { gatewayDiscovery+: { adminApiService+: { namespace: namespace } } } },
      },
      withAdminApiService(adminApiService): { ingressController+: { gatewayDiscovery+: { adminApiService: adminApiService } } },
      // **Note:** This function merges passed data with existing values
      withAdminApiServiceMixin(adminApiService): { ingressController+: { gatewayDiscovery+: { adminApiService+: adminApiService } } },
      // Default: `false`
      withEnabled(enabled): { ingressController+: { gatewayDiscovery+: { enabled: enabled } } },
      // Default: `false`
      withGenerateAdminApiService(generateAdminApiService): { ingressController+: { gatewayDiscovery+: { generateAdminApiService: generateAdminApiService } } },
    },
    image: {
      // Optionally set a semantic version for version-gated features. This can normally be left unset. You only need to set this if your tag is not a semver string, such as when you are using a "next" tag. Set this to the effective semantic version of your tag: for example if using a "next" image for an unreleased 3.1.0 version, set this to "3.1.0".
      withEffectiveSemver(effectiveSemver): { ingressController+: { image+: { effectiveSemver: effectiveSemver } } },
      // Default: `"kong/kubernetes-ingress-controller"`
      withRepository(repository): { ingressController+: { image+: { repository: repository } } },
      // Default: `"3.5"`
      withTag(tag): { ingressController+: { image+: { tag: tag } } },
    },
    konnect: {
      license: {
        // Specifies whether the controller should fetch a license from Konnect and apply it to managed Gateways.
        //
        // Default: `false`
        withEnabled(enabled): { ingressController+: { konnect+: { license+: { enabled: enabled } } } },
      },
      // Specifies a Konnect API hostname that the controller will use to push its data-plane config to. By default, this is set to US region's production API hostname. If you are using a different region, you can set this to the appropriate hostname (e.g. "eu.kic.api.konghq.com").
      //
      // Default: `"us.kic.api.konghq.com"`
      withApiHostname(apiHostname): { ingressController+: { konnect+: { apiHostname: apiHostname } } },
      // Specifies a Konnect Control Plane's ID that the controller will push its data-plane config to.
      //
      // Default: `""`
      withControlPlaneID(controlPlaneID): { ingressController+: { konnect+: { controlPlaneID: controlPlaneID } } },
      // Default: `false`
      withEnabled(enabled): { ingressController+: { konnect+: { enabled: enabled } } },
      withLicense(license): { ingressController+: { konnect+: { license: license } } },
      // **Note:** This function merges passed data with existing values
      withLicenseMixin(license): { ingressController+: { konnect+: { license+: license } } },
      // Default: `""`
      withRuntimeGroupID(runtimeGroupID): { ingressController+: { konnect+: { runtimeGroupID: runtimeGroupID } } },
      // Specifies a secret that contains a client TLS certificate that the controller will use to authenticate against Konnect APIs.
      //
      // Default: `"konnect-client-tls"`
      withTlsClientCertSecretName(tlsClientCertSecretName): { ingressController+: { konnect+: { tlsClientCertSecretName: tlsClientCertSecretName } } },
    },
    // general properties
    livenessProbe: {
      httpGet: {
        // Default: `"/healthz"`
        withPath(path): { ingressController+: { livenessProbe+: { httpGet+: { path: path } } } },
        // Default: `10254`
        withPort(port): { ingressController+: { livenessProbe+: { httpGet+: { port: port } } } },
        // Default: `"HTTP"`
        withScheme(scheme): { ingressController+: { livenessProbe+: { httpGet+: { scheme: scheme } } } },
      },
      // Default: `3`
      withFailureThreshold(failureThreshold): { ingressController+: { livenessProbe+: { failureThreshold: failureThreshold } } },
      withHttpGet(httpGet): { ingressController+: { livenessProbe+: { httpGet: httpGet } } },
      // **Note:** This function merges passed data with existing values
      withHttpGetMixin(httpGet): { ingressController+: { livenessProbe+: { httpGet+: httpGet } } },
      // Default: `5`
      withInitialDelaySeconds(initialDelaySeconds): { ingressController+: { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Default: `10`
      withPeriodSeconds(periodSeconds): { ingressController+: { livenessProbe+: { periodSeconds: periodSeconds } } },
      // Default: `1`
      withSuccessThreshold(successThreshold): { ingressController+: { livenessProbe+: { successThreshold: successThreshold } } },
      // Default: `5`
      withTimeoutSeconds(timeoutSeconds): { ingressController+: { livenessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    // Transforms each element using the function f.
    mapArgs(f): { ingressController+: { args: std.map(f, super.args) } },
    // Transforms each element using the function f.
    mapEnvFrom(f): { ingressController+: { envFrom: std.map(f, super.envFrom) } },
    // Transforms each element using the function f.
    mapWatchNamespaces(f): { ingressController+: { watchNamespaces: std.map(f, super.watchNamespaces) } },
    rbac: {
      gatewayAPI: {
        // Specifies whether RBAC policy rules for Gateway API resources should be generated regardless of the presence of Gateway API CRDs in the cluster. If this is disabled then RBAC policy rules for Gateway API resources will only be generated if the Gateway API CRDs are present in the cluster.
        //
        // Default: `true`
        withEnabled(enabled): { ingressController+: { rbac+: { gatewayAPI+: { enabled: enabled } } } },
      },
      // Specifies whether RBAC resources should be created
      //
      // Default: `true`
      withCreate(create): { ingressController+: { rbac+: { create: create } } },
      // Set to `false` to disable creating ClusterRole and ClusterRoleBinding, for the use cases where using ClusterRoles is not allowed. Disabling ClusterRoles causes them fail, so you need to disable the controllers when setting it to `false`. The resources includes:
      //
      // Default: `true`
      withEnableClusterRoles(enableClusterRoles): { ingressController+: { rbac+: { enableClusterRoles: enableClusterRoles } } },
      withGatewayAPI(gatewayAPI): { ingressController+: { rbac+: { gatewayAPI: gatewayAPI } } },
      // **Note:** This function merges passed data with existing values
      withGatewayAPIMixin(gatewayAPI): { ingressController+: { rbac+: { gatewayAPI+: gatewayAPI } } },
    },
    readinessProbe: {
      httpGet: {
        // Default: `"/readyz"`
        withPath(path): { ingressController+: { readinessProbe+: { httpGet+: { path: path } } } },
        // Default: `10254`
        withPort(port): { ingressController+: { readinessProbe+: { httpGet+: { port: port } } } },
        // Default: `"HTTP"`
        withScheme(scheme): { ingressController+: { readinessProbe+: { httpGet+: { scheme: scheme } } } },
      },
      // Default: `3`
      withFailureThreshold(failureThreshold): { ingressController+: { readinessProbe+: { failureThreshold: failureThreshold } } },
      withHttpGet(httpGet): { ingressController+: { readinessProbe+: { httpGet: httpGet } } },
      // **Note:** This function merges passed data with existing values
      withHttpGetMixin(httpGet): { ingressController+: { readinessProbe+: { httpGet+: httpGet } } },
      // Default: `5`
      withInitialDelaySeconds(initialDelaySeconds): { ingressController+: { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } } },
      // Default: `10`
      withPeriodSeconds(periodSeconds): { ingressController+: { readinessProbe+: { periodSeconds: periodSeconds } } },
      // Default: `1`
      withSuccessThreshold(successThreshold): { ingressController+: { readinessProbe+: { successThreshold: successThreshold } } },
      // Default: `5`
      withTimeoutSeconds(timeoutSeconds): { ingressController+: { readinessProbe+: { timeoutSeconds: timeoutSeconds } } },
    },
    withAdminApi(adminApi): { ingressController+: { adminApi: adminApi } },
    // **Note:** This function merges passed data with existing values
    withAdminApiMixin(adminApi): { ingressController+: { adminApi+: adminApi } },
    withAdmissionWebhook(admissionWebhook): { ingressController+: { admissionWebhook: admissionWebhook } },
    // **Note:** This function merges passed data with existing values
    withAdmissionWebhookMixin(admissionWebhook): { ingressController+: { admissionWebhook+: admissionWebhook } },
    withArgs(args): { ingressController+: { args: if std.isArray(v=args) then args else [args] } },
    // **Note:** This function appends passed data to existing values
    withArgsMixin(args): { ingressController+: { args+: if std.isArray(v=args) then args else [args] } },
    // Check existence and create the `IngressClass` with given name in the cluster. You can set it to `false` to disable the creation of `IngressClass` if your user to run helm does not have the permission to create `IngressClass`es.
    //
    // Default: `true`
    withCreateIngressClass(createIngressClass): { ingressController+: { createIngressClass: createIngressClass } },
    // Default: `true`
    withEnabled(enabled): { ingressController+: { enabled: enabled } },
    // Specify Kong Ingress Controller configuration via environment variables
    withEnv(env): { ingressController+: { env: env } },
    // Load all ConfigMap or Secret keys as environment variables: https://kubernetes.io/docs/tasks/configure-pod-container/configure-pod-configmap/#configure-all-key-value-pairs-in-a-configmap-as-container-environment-variables
    withEnvFrom(envFrom): { ingressController+: { envFrom: if std.isArray(v=envFrom) then envFrom else [envFrom] } },
    // Load all ConfigMap or Secret keys as environment variables: https://kubernetes.io/docs/tasks/configure-pod-container/configure-pod-configmap/#configure-all-key-value-pairs-in-a-configmap-as-container-environment-variables
    //
    // **Note:** This function appends passed data to existing values
    withEnvFromMixin(envFrom): { ingressController+: { envFrom+: if std.isArray(v=envFrom) then envFrom else [envFrom] } },
    // Specify Kong Ingress Controller configuration via environment variables
    //
    // **Note:** This function merges passed data with existing values
    withEnvMixin(env): { ingressController+: { env+: env } },
    withGatewayDiscovery(gatewayDiscovery): { ingressController+: { gatewayDiscovery: gatewayDiscovery } },
    // **Note:** This function merges passed data with existing values
    withGatewayDiscoveryMixin(gatewayDiscovery): { ingressController+: { gatewayDiscovery+: gatewayDiscovery } },
    withImage(image): { ingressController+: { image: image } },
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { ingressController+: { image+: image } },
    // Default: `"kong"`
    withIngressClass(ingressClass): { ingressController+: { ingressClass: ingressClass } },
    // annotations for IngressClass resource (Kubernetes 1.18+)
    withIngressClassAnnotations(ingressClassAnnotations): { ingressController+: { ingressClassAnnotations: ingressClassAnnotations } },
    // annotations for IngressClass resource (Kubernetes 1.18+)
    //
    // **Note:** This function merges passed data with existing values
    withIngressClassAnnotationsMixin(ingressClassAnnotations): { ingressController+: { ingressClassAnnotations+: ingressClassAnnotations } },
    withKonnect(konnect): { ingressController+: { konnect: konnect } },
    // **Note:** This function merges passed data with existing values
    withKonnectMixin(konnect): { ingressController+: { konnect+: konnect } },
    // general properties
    withLivenessProbe(livenessProbe): { ingressController+: { livenessProbe: livenessProbe } },
    // general properties
    //
    // **Note:** This function merges passed data with existing values
    withLivenessProbeMixin(livenessProbe): { ingressController+: { livenessProbe+: livenessProbe } },
    withRbac(rbac): { ingressController+: { rbac: rbac } },
    // **Note:** This function merges passed data with existing values
    withRbacMixin(rbac): { ingressController+: { rbac+: rbac } },
    withReadinessProbe(readinessProbe): { ingressController+: { readinessProbe: readinessProbe } },
    // **Note:** This function merges passed data with existing values
    withReadinessProbeMixin(readinessProbe): { ingressController+: { readinessProbe+: readinessProbe } },
    withResources(resources): { ingressController+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { ingressController+: { resources+: resources } },
    // Specify individual namespaces to watch for ingress configuration. By default, when no namespaces are set, the controller watches all namespaces and uses a ClusterRole to grant access to Kubernetes resources. When you list specific namespaces, the controller will watch those namespaces only and will create namespaced-scoped Roles for each of them. The controller will still use a ClusterRole for cluster-scoped resources. Requires controller 2.0.0 or newer.
    withWatchNamespaces(watchNamespaces): { ingressController+: { watchNamespaces: if std.isArray(v=watchNamespaces) then watchNamespaces else [watchNamespaces] } },
    // Specify individual namespaces to watch for ingress configuration. By default, when no namespaces are set, the controller watches all namespaces and uses a ClusterRole to grant access to Kubernetes resources. When you list specific namespaces, the controller will watch those namespaces only and will create namespaced-scoped Roles for each of them. The controller will still use a ClusterRole for cluster-scoped resources. Requires controller 2.0.0 or newer.
    //
    // **Note:** This function appends passed data to existing values
    withWatchNamespacesMixin(watchNamespaces): { ingressController+: { watchNamespaces+: if std.isArray(v=watchNamespaces) then watchNamespaces else [watchNamespaces] } },
  },
  // Proxy container lifecycle hooks
  lifecycle: {
    preStop: {
      exec: {
        // Transforms each element using the function f.
        mapCommand(f): { lifecycle+: { preStop+: { exec+: { command: std.map(f, super.command) } } } },
        // kong quit has a default timeout of 10 seconds, and a default wait of 0 seconds.
        withCommand(command): { lifecycle+: { preStop+: { exec+: { command: if std.isArray(v=command) then command else [command] } } } },
        // kong quit has a default timeout of 10 seconds, and a default wait of 0 seconds.
        //
        // **Note:** This function appends passed data to existing values
        withCommandMixin(command): { lifecycle+: { preStop+: { exec+: { command+: if std.isArray(v=command) then command else [command] } } } },
      },
      withExec(exec): { lifecycle+: { preStop+: { exec: exec } } },
      // **Note:** This function merges passed data with existing values
      withExecMixin(exec): { lifecycle+: { preStop+: { exec+: exec } } },
    },
    withPreStop(preStop): { lifecycle+: { preStop: preStop } },
    // **Note:** This function merges passed data with existing values
    withPreStopMixin(preStop): { lifecycle+: { preStop+: preStop } },
  },
  // livenessProbe for Kong pods
  livenessProbe: {
    httpGet: {
      // Default: `"/status"`
      withPath(path): { livenessProbe+: { httpGet+: { path: path } } },
      // Default: `"status"`
      withPort(port): { livenessProbe+: { httpGet+: { port: port } } },
      // Default: `"HTTP"`
      withScheme(scheme): { livenessProbe+: { httpGet+: { scheme: scheme } } },
    },
    // Default: `3`
    withFailureThreshold(failureThreshold): { livenessProbe+: { failureThreshold: failureThreshold } },
    withHttpGet(httpGet): { livenessProbe+: { httpGet: httpGet } },
    // **Note:** This function merges passed data with existing values
    withHttpGetMixin(httpGet): { livenessProbe+: { httpGet+: httpGet } },
    // Default: `5`
    withInitialDelaySeconds(initialDelaySeconds): { livenessProbe+: { initialDelaySeconds: initialDelaySeconds } },
    // Default: `10`
    withPeriodSeconds(periodSeconds): { livenessProbe+: { periodSeconds: periodSeconds } },
    // Default: `1`
    withSuccessThreshold(successThreshold): { livenessProbe+: { successThreshold: successThreshold } },
    // Default: `5`
    withTimeoutSeconds(timeoutSeconds): { livenessProbe+: { timeoutSeconds: timeoutSeconds } },
  },
  manager: {
    http: {
      // Transforms each element using the function f.
      mapParameters(f): { manager+: { http+: { parameters: std.map(f, super.parameters) } } },
      // Default: `8002`
      withContainerPort(containerPort): { manager+: { http+: { containerPort: containerPort } } },
      // Enable plaintext HTTP listen for Kong Manager
      //
      // Default: `true`
      withEnabled(enabled): { manager+: { http+: { enabled: enabled } } },
      // Set a nodePort which is available if service type is NodePort Additional listen parameters, e.g. "reuseport", "backlog=16384"
      withParameters(parameters): { manager+: { http+: { parameters: if std.isArray(v=parameters) then parameters else [parameters] } } },
      // Set a nodePort which is available if service type is NodePort Additional listen parameters, e.g. "reuseport", "backlog=16384"
      //
      // **Note:** This function appends passed data to existing values
      withParametersMixin(parameters): { manager+: { http+: { parameters+: if std.isArray(v=parameters) then parameters else [parameters] } } },
      // Default: `8002`
      withServicePort(servicePort): { manager+: { http+: { servicePort: servicePort } } },
    },
    ingress: {
      // Map of ingress annotations.
      withAnnotations(annotations): { manager+: { ingress+: { annotations: annotations } } },
      // Map of ingress annotations.
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { manager+: { ingress+: { annotations+: annotations } } },
      // Enable/disable exposure using ingress.
      //
      // Default: `false`
      withEnabled(enabled): { manager+: { ingress+: { enabled: enabled } } },
      // TLS secret name. Ingress hostname
      withHostname(hostname): { manager+: { ingress+: { hostname: hostname } } },
      withIngressClassName(ingressClassName): { manager+: { ingress+: { ingressClassName: ingressClassName } } },
      // Ingress path.
      //
      // Default: `"/"`
      withPath(path): { manager+: { ingress+: { path: path } } },
      // Each path in an Ingress is required to have a corresponding path type. (ImplementationSpecific/Exact/Prefix)
      //
      // Default: `"ImplementationSpecific"`
      withPathType(pathType): { manager+: { ingress+: { pathType: pathType } } },
    },
    // Transforms each element using the function f.
    mapIpFamilies(f): { manager+: { ipFamilies: std.map(f, super.ipFamilies) } },
    tls: {
      // Transforms each element using the function f.
      mapParameters(f): { manager+: { tls+: { parameters: std.map(f, super.parameters) } } },
      // Default: `8445`
      withContainerPort(containerPort): { manager+: { tls+: { containerPort: containerPort } } },
      // Enable HTTPS listen for Kong Manager
      //
      // Default: `true`
      withEnabled(enabled): { manager+: { tls+: { enabled: enabled } } },
      // Set a nodePort which is available if service type is NodePort Additional listen parameters, e.g. "reuseport", "backlog=16384"
      withParameters(parameters): { manager+: { tls+: { parameters: if std.isArray(v=parameters) then parameters else [parameters] } } },
      // Set a nodePort which is available if service type is NodePort Additional listen parameters, e.g. "reuseport", "backlog=16384"
      //
      // **Note:** This function appends passed data to existing values
      withParametersMixin(parameters): { manager+: { tls+: { parameters+: if std.isArray(v=parameters) then parameters else [parameters] } } },
      // Default: `8445`
      withServicePort(servicePort): { manager+: { tls+: { servicePort: servicePort } } },
    },
    // To specify annotations or labels for the Manager service, add them to the respective "annotations" or "labels" dictionaries below.
    withAnnotations(annotations): { manager+: { annotations: annotations } },
    // To specify annotations or labels for the Manager service, add them to the respective "annotations" or "labels" dictionaries below.
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { manager+: { annotations+: annotations } },
    // Enable creating a Kubernetes service for Kong Manager
    //
    // Default: `true`
    withEnabled(enabled): { manager+: { enabled: enabled } },
    withHttp(http): { manager+: { http: http } },
    // **Note:** This function merges passed data with existing values
    withHttpMixin(http): { manager+: { http+: http } },
    withIngress(ingress): { manager+: { ingress: ingress } },
    // **Note:** This function merges passed data with existing values
    withIngressMixin(ingress): { manager+: { ingress+: ingress } },
    withIpFamilies(ipFamilies): { manager+: { ipFamilies: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } },
    // **Note:** This function appends passed data to existing values
    withIpFamiliesMixin(ipFamilies): { manager+: { ipFamilies+: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } },
    withIpFamilyPolicy(ipFamilyPolicy): { manager+: { ipFamilyPolicy: ipFamilyPolicy } },
    withLabels(labels): { manager+: { labels: labels } },
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { manager+: { labels+: labels } },
    withLoadBalancerClass(loadBalancerClass): { manager+: { loadBalancerClass: loadBalancerClass } },
    withTls(tls): { manager+: { tls: tls } },
    // **Note:** This function merges passed data with existing values
    withTlsMixin(tls): { manager+: { tls+: tls } },
    withTrafficDistribution(trafficDistribution): { manager+: { trafficDistribution: trafficDistribution } },
    // Default: `"NodePort"`
    withType(type): { manager+: { type: type } },
  },
  // Transforms each element using the function f.
  mapEnvFrom(f): { envFrom: std.map(f, super.envFrom) },
  // Transforms each element using the function f.
  mapExtraConfigMaps(f): { extraConfigMaps: std.map(f, super.extraConfigMaps) },
  // Transforms each element using the function f.
  mapExtraObjects(f): { extraObjects: std.map(f, super.extraObjects) },
  // Transforms each element using the function f.
  mapExtraSecrets(f): { extraSecrets: std.map(f, super.extraSecrets) },
  // Transforms each element using the function f.
  mapSecretVolumes(f): { secretVolumes: std.map(f, super.secretVolumes) },
  // Transforms each element using the function f.
  mapTolerations(f): { tolerations: std.map(f, super.tolerations) },
  // Enable/disable migration jobs, and set annotations for them
  migrations: {
    // Annotations to apply to migrations job pods By default, these disable service mesh sidecar injection for Istio and Kuma, as the sidecar containers do not terminate and prevent the jobs from completing
    annotations: {
      // Default: `false`
      withSidecarIstioIoInject(sidecarIstioIoInject): { migrations+: { annotations+: { 'sidecar.istio.io/inject': sidecarIstioIoInject } } },
    },
    // Annotations to apply to migrations job pods By default, these disable service mesh sidecar injection for Istio and Kuma, as the sidecar containers do not terminate and prevent the jobs from completing
    withAnnotations(annotations): { migrations+: { annotations: annotations } },
    // Annotations to apply to migrations job pods By default, these disable service mesh sidecar injection for Istio and Kuma, as the sidecar containers do not terminate and prevent the jobs from completing
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { migrations+: { annotations+: annotations } },
    // Optionally set a backoffLimit. If none is set, Jobs will use the cluster default
    withBackoffLimit(backoffLimit): { migrations+: { backoffLimit: backoffLimit } },
    // Additional annotations to apply to migration jobs This is helpful in certain non-Helm installation situations such as GitOps where additional control is required around this job creation.
    withJobAnnotations(jobAnnotations): { migrations+: { jobAnnotations: jobAnnotations } },
    // Additional annotations to apply to migration jobs This is helpful in certain non-Helm installation situations such as GitOps where additional control is required around this job creation.
    //
    // **Note:** This function merges passed data with existing values
    withJobAnnotationsMixin(jobAnnotations): { migrations+: { jobAnnotations+: jobAnnotations } },
    // Enable post-upgrade migrations (run "kong migrations finish")
    //
    // Default: `true`
    withPostUpgrade(postUpgrade): { migrations+: { postUpgrade: postUpgrade } },
    // Enable pre-upgrade migrations (run "kong migrations up")
    //
    // Default: `true`
    withPreUpgrade(preUpgrade): { migrations+: { preUpgrade: preUpgrade } },
    withResources(resources): { migrations+: { resources: resources } },
    // **Note:** This function merges passed data with existing values
    withResourcesMixin(resources): { migrations+: { resources+: resources } },
    // Optionally set to specify the time-to-live (TTL) for a pod after it has completed its execution before automatic deletion. If left unset, pod lifetime is indefinite.
    withTtlSecondsAfterFinished(ttlSecondsAfterFinished): { migrations+: { ttlSecondsAfterFinished: ttlSecondsAfterFinished } },
  },
  // Annotation to be added to Kong pods
  podAnnotations: {
    // Default: `"enabled"`
    withKumaIoGateway(kumaIoGateway): { podAnnotations+: { 'kuma.io/gateway': kumaIoGateway } },
    // Default: `""`
    withTrafficSidecarIstioIoIncludeInboundPorts(trafficSidecarIstioIoIncludeInboundPorts): { podAnnotations+: { 'traffic.sidecar.istio.io/includeInboundPorts': trafficSidecarIstioIoIncludeInboundPorts } },
  },
  // Kong Pod Disruption Budget
  podDisruptionBudget: {
    // Default: `false`
    withEnabled(enabled): { podDisruptionBudget+: { enabled: enabled } },
    // Uncomment only one of the following when enabled is set to true
    //
    // Default: `"IfHealthyBudget"`
    withUnhealthyPodEvictionPolicy(unhealthyPodEvictionPolicy): { podDisruptionBudget+: { unhealthyPodEvictionPolicy: unhealthyPodEvictionPolicy } },
  },
  podSecurityPolicy: {
    spec: {
      fsGroup: {
        // Default: `"RunAsAny"`
        withRule(rule): { podSecurityPolicy+: { spec+: { fsGroup+: { rule: rule } } } },
      },
      // Transforms each element using the function f.
      mapVolumes(f): { podSecurityPolicy+: { spec+: { volumes: std.map(f, super.volumes) } } },
      runAsGroup: {
        // Default: `"RunAsAny"`
        withRule(rule): { podSecurityPolicy+: { spec+: { runAsGroup+: { rule: rule } } } },
      },
      runAsUser: {
        // Default: `"RunAsAny"`
        withRule(rule): { podSecurityPolicy+: { spec+: { runAsUser+: { rule: rule } } } },
      },
      seLinux: {
        // Default: `"RunAsAny"`
        withRule(rule): { podSecurityPolicy+: { spec+: { seLinux+: { rule: rule } } } },
      },
      supplementalGroups: {
        // Default: `"RunAsAny"`
        withRule(rule): { podSecurityPolicy+: { spec+: { supplementalGroups+: { rule: rule } } } },
      },
      // Default: `false`
      withAllowPrivilegeEscalation(allowPrivilegeEscalation): { podSecurityPolicy+: { spec+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } },
      withFsGroup(fsGroup): { podSecurityPolicy+: { spec+: { fsGroup: fsGroup } } },
      // **Note:** This function merges passed data with existing values
      withFsGroupMixin(fsGroup): { podSecurityPolicy+: { spec+: { fsGroup+: fsGroup } } },
      // Default: `false`
      withHostIPC(hostIPC): { podSecurityPolicy+: { spec+: { hostIPC: hostIPC } } },
      // Default: `false`
      withHostNetwork(hostNetwork): { podSecurityPolicy+: { spec+: { hostNetwork: hostNetwork } } },
      // Default: `false`
      withHostPID(hostPID): { podSecurityPolicy+: { spec+: { hostPID: hostPID } } },
      // Default: `false`
      withPrivileged(privileged): { podSecurityPolicy+: { spec+: { privileged: privileged } } },
      // Make the root filesystem read-only. This is not compatible with Kong Enterprise <1.5. If you use Kong Enterprise <1.5, this must be set to false.
      //
      // Default: `true`
      withReadOnlyRootFilesystem(readOnlyRootFilesystem): { podSecurityPolicy+: { spec+: { readOnlyRootFilesystem: readOnlyRootFilesystem } } },
      withRunAsGroup(runAsGroup): { podSecurityPolicy+: { spec+: { runAsGroup: runAsGroup } } },
      // **Note:** This function merges passed data with existing values
      withRunAsGroupMixin(runAsGroup): { podSecurityPolicy+: { spec+: { runAsGroup+: runAsGroup } } },
      withRunAsUser(runAsUser): { podSecurityPolicy+: { spec+: { runAsUser: runAsUser } } },
      // **Note:** This function merges passed data with existing values
      withRunAsUserMixin(runAsUser): { podSecurityPolicy+: { spec+: { runAsUser+: runAsUser } } },
      withSeLinux(seLinux): { podSecurityPolicy+: { spec+: { seLinux: seLinux } } },
      // **Note:** This function merges passed data with existing values
      withSeLinuxMixin(seLinux): { podSecurityPolicy+: { spec+: { seLinux+: seLinux } } },
      withSupplementalGroups(supplementalGroups): { podSecurityPolicy+: { spec+: { supplementalGroups: supplementalGroups } } },
      // **Note:** This function merges passed data with existing values
      withSupplementalGroupsMixin(supplementalGroups): { podSecurityPolicy+: { spec+: { supplementalGroups+: supplementalGroups } } },
      withVolumes(volumes): { podSecurityPolicy+: { spec+: { volumes: if std.isArray(v=volumes) then volumes else [volumes] } } },
      // **Note:** This function appends passed data to existing values
      withVolumesMixin(volumes): { podSecurityPolicy+: { spec+: { volumes+: if std.isArray(v=volumes) then volumes else [volumes] } } },
    },
    withAnnotations(annotations): { podSecurityPolicy+: { annotations: annotations } },
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { podSecurityPolicy+: { annotations+: annotations } },
    // Default: `false`
    withEnabled(enabled): { podSecurityPolicy+: { enabled: enabled } },
    withLabels(labels): { podSecurityPolicy+: { labels: labels } },
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { podSecurityPolicy+: { labels+: labels } },
    withSpec(spec): { podSecurityPolicy+: { spec: spec } },
    // **Note:** This function merges passed data with existing values
    withSpecMixin(spec): { podSecurityPolicy+: { spec+: spec } },
  },
  portal: {
    http: {
      // Transforms each element using the function f.
      mapParameters(f): { portal+: { http+: { parameters: std.map(f, super.parameters) } } },
      // Default: `8003`
      withContainerPort(containerPort): { portal+: { http+: { containerPort: containerPort } } },
      // Enable plaintext HTTP listen for the Developer Portal
      //
      // Default: `true`
      withEnabled(enabled): { portal+: { http+: { enabled: enabled } } },
      // Set a nodePort which is available if service type is NodePort Additional listen parameters, e.g. "reuseport", "backlog=16384"
      withParameters(parameters): { portal+: { http+: { parameters: if std.isArray(v=parameters) then parameters else [parameters] } } },
      // Set a nodePort which is available if service type is NodePort Additional listen parameters, e.g. "reuseport", "backlog=16384"
      //
      // **Note:** This function appends passed data to existing values
      withParametersMixin(parameters): { portal+: { http+: { parameters+: if std.isArray(v=parameters) then parameters else [parameters] } } },
      // Default: `8003`
      withServicePort(servicePort): { portal+: { http+: { servicePort: servicePort } } },
    },
    ingress: {
      // Map of ingress annotations.
      withAnnotations(annotations): { portal+: { ingress+: { annotations: annotations } } },
      // Map of ingress annotations.
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { portal+: { ingress+: { annotations+: annotations } } },
      // Enable/disable exposure using ingress.
      //
      // Default: `false`
      withEnabled(enabled): { portal+: { ingress+: { enabled: enabled } } },
      // TLS secret name. Ingress hostname
      withHostname(hostname): { portal+: { ingress+: { hostname: hostname } } },
      withIngressClassName(ingressClassName): { portal+: { ingress+: { ingressClassName: ingressClassName } } },
      // Ingress path.
      //
      // Default: `"/"`
      withPath(path): { portal+: { ingress+: { path: path } } },
      // Each path in an Ingress is required to have a corresponding path type. (ImplementationSpecific/Exact/Prefix)
      //
      // Default: `"ImplementationSpecific"`
      withPathType(pathType): { portal+: { ingress+: { pathType: pathType } } },
    },
    // Transforms each element using the function f.
    mapIpFamilies(f): { portal+: { ipFamilies: std.map(f, super.ipFamilies) } },
    tls: {
      // Transforms each element using the function f.
      mapParameters(f): { portal+: { tls+: { parameters: std.map(f, super.parameters) } } },
      // Default: `8446`
      withContainerPort(containerPort): { portal+: { tls+: { containerPort: containerPort } } },
      // Enable HTTPS listen for the Developer Portal
      //
      // Default: `true`
      withEnabled(enabled): { portal+: { tls+: { enabled: enabled } } },
      // Set a nodePort which is available if service type is NodePort Additional listen parameters, e.g. "reuseport", "backlog=16384"
      withParameters(parameters): { portal+: { tls+: { parameters: if std.isArray(v=parameters) then parameters else [parameters] } } },
      // Set a nodePort which is available if service type is NodePort Additional listen parameters, e.g. "reuseport", "backlog=16384"
      //
      // **Note:** This function appends passed data to existing values
      withParametersMixin(parameters): { portal+: { tls+: { parameters+: if std.isArray(v=parameters) then parameters else [parameters] } } },
      // Default: `8446`
      withServicePort(servicePort): { portal+: { tls+: { servicePort: servicePort } } },
    },
    // To specify annotations or labels for the Portal service, add them to the respective "annotations" or "labels" dictionaries below.
    withAnnotations(annotations): { portal+: { annotations: annotations } },
    // To specify annotations or labels for the Portal service, add them to the respective "annotations" or "labels" dictionaries below.
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { portal+: { annotations+: annotations } },
    // Enable creating a Kubernetes service for the Developer Portal
    //
    // Default: `true`
    withEnabled(enabled): { portal+: { enabled: enabled } },
    withHttp(http): { portal+: { http: http } },
    // **Note:** This function merges passed data with existing values
    withHttpMixin(http): { portal+: { http+: http } },
    withIngress(ingress): { portal+: { ingress: ingress } },
    // **Note:** This function merges passed data with existing values
    withIngressMixin(ingress): { portal+: { ingress+: ingress } },
    withIpFamilies(ipFamilies): { portal+: { ipFamilies: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } },
    // **Note:** This function appends passed data to existing values
    withIpFamiliesMixin(ipFamilies): { portal+: { ipFamilies+: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } },
    withIpFamilyPolicy(ipFamilyPolicy): { portal+: { ipFamilyPolicy: ipFamilyPolicy } },
    withLabels(labels): { portal+: { labels: labels } },
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { portal+: { labels+: labels } },
    withLoadBalancerClass(loadBalancerClass): { portal+: { loadBalancerClass: loadBalancerClass } },
    withTls(tls): { portal+: { tls: tls } },
    // **Note:** This function merges passed data with existing values
    withTlsMixin(tls): { portal+: { tls+: tls } },
    withTrafficDistribution(trafficDistribution): { portal+: { trafficDistribution: trafficDistribution } },
    // Default: `"NodePort"`
    withType(type): { portal+: { type: type } },
  },
  portalapi: {
    http: {
      // Transforms each element using the function f.
      mapParameters(f): { portalapi+: { http+: { parameters: std.map(f, super.parameters) } } },
      // Default: `8004`
      withContainerPort(containerPort): { portalapi+: { http+: { containerPort: containerPort } } },
      // Enable plaintext HTTP listen for the Developer Portal API
      //
      // Default: `true`
      withEnabled(enabled): { portalapi+: { http+: { enabled: enabled } } },
      // Set a nodePort which is available if service type is NodePort Additional listen parameters, e.g. "reuseport", "backlog=16384"
      withParameters(parameters): { portalapi+: { http+: { parameters: if std.isArray(v=parameters) then parameters else [parameters] } } },
      // Set a nodePort which is available if service type is NodePort Additional listen parameters, e.g. "reuseport", "backlog=16384"
      //
      // **Note:** This function appends passed data to existing values
      withParametersMixin(parameters): { portalapi+: { http+: { parameters+: if std.isArray(v=parameters) then parameters else [parameters] } } },
      // Default: `8004`
      withServicePort(servicePort): { portalapi+: { http+: { servicePort: servicePort } } },
    },
    ingress: {
      // Map of ingress annotations.
      withAnnotations(annotations): { portalapi+: { ingress+: { annotations: annotations } } },
      // Map of ingress annotations.
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { portalapi+: { ingress+: { annotations+: annotations } } },
      // Enable/disable exposure using ingress.
      //
      // Default: `false`
      withEnabled(enabled): { portalapi+: { ingress+: { enabled: enabled } } },
      // TLS secret name. Ingress hostname
      withHostname(hostname): { portalapi+: { ingress+: { hostname: hostname } } },
      withIngressClassName(ingressClassName): { portalapi+: { ingress+: { ingressClassName: ingressClassName } } },
      // Ingress path.
      //
      // Default: `"/"`
      withPath(path): { portalapi+: { ingress+: { path: path } } },
      // Each path in an Ingress is required to have a corresponding path type. (ImplementationSpecific/Exact/Prefix)
      //
      // Default: `"ImplementationSpecific"`
      withPathType(pathType): { portalapi+: { ingress+: { pathType: pathType } } },
    },
    // Transforms each element using the function f.
    mapIpFamilies(f): { portalapi+: { ipFamilies: std.map(f, super.ipFamilies) } },
    tls: {
      // Transforms each element using the function f.
      mapParameters(f): { portalapi+: { tls+: { parameters: std.map(f, super.parameters) } } },
      // Default: `8447`
      withContainerPort(containerPort): { portalapi+: { tls+: { containerPort: containerPort } } },
      // Enable HTTPS listen for the Developer Portal API
      //
      // Default: `true`
      withEnabled(enabled): { portalapi+: { tls+: { enabled: enabled } } },
      // Set a nodePort which is available if service type is NodePort Additional listen parameters, e.g. "reuseport", "backlog=16384"
      withParameters(parameters): { portalapi+: { tls+: { parameters: if std.isArray(v=parameters) then parameters else [parameters] } } },
      // Set a nodePort which is available if service type is NodePort Additional listen parameters, e.g. "reuseport", "backlog=16384"
      //
      // **Note:** This function appends passed data to existing values
      withParametersMixin(parameters): { portalapi+: { tls+: { parameters+: if std.isArray(v=parameters) then parameters else [parameters] } } },
      // Default: `8447`
      withServicePort(servicePort): { portalapi+: { tls+: { servicePort: servicePort } } },
    },
    // To specify annotations or labels for the Portal API service, add them to the respective "annotations" or "labels" dictionaries below.
    withAnnotations(annotations): { portalapi+: { annotations: annotations } },
    // To specify annotations or labels for the Portal API service, add them to the respective "annotations" or "labels" dictionaries below.
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { portalapi+: { annotations+: annotations } },
    // Enable creating a Kubernetes service for the Developer Portal API
    //
    // Default: `true`
    withEnabled(enabled): { portalapi+: { enabled: enabled } },
    withHttp(http): { portalapi+: { http: http } },
    // **Note:** This function merges passed data with existing values
    withHttpMixin(http): { portalapi+: { http+: http } },
    withIngress(ingress): { portalapi+: { ingress: ingress } },
    // **Note:** This function merges passed data with existing values
    withIngressMixin(ingress): { portalapi+: { ingress+: ingress } },
    withIpFamilies(ipFamilies): { portalapi+: { ipFamilies: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } },
    // **Note:** This function appends passed data to existing values
    withIpFamiliesMixin(ipFamilies): { portalapi+: { ipFamilies+: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } },
    withIpFamilyPolicy(ipFamilyPolicy): { portalapi+: { ipFamilyPolicy: ipFamilyPolicy } },
    withLabels(labels): { portalapi+: { labels: labels } },
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { portalapi+: { labels+: labels } },
    withLoadBalancerClass(loadBalancerClass): { portalapi+: { loadBalancerClass: loadBalancerClass } },
    withTls(tls): { portalapi+: { tls: tls } },
    // **Note:** This function merges passed data with existing values
    withTlsMixin(tls): { portalapi+: { tls+: tls } },
    withTrafficDistribution(trafficDistribution): { portalapi+: { trafficDistribution: trafficDistribution } },
    // Default: `"NodePort"`
    withType(type): { portalapi+: { type: type } },
  },
  postgresql: {
    auth: {
      // Default: `"kong"`
      withDatabase(database): { postgresql+: { auth+: { database: database } } },
      // Default: `"kong"`
      withUsername(username): { postgresql+: { auth+: { username: username } } },
    },
    // Default bitnami/postgres image is not available anymore, see: https://github.com/bitnami/containers/issues/83267 for details. If you want to use a DB backed Kong installation with Postgres, provide your own image here.
    image: {
      // Default: `""`
      withRegistry(registry): { postgresql+: { image+: { registry: registry } } },
      // Default: `""`
      withRepository(repository): { postgresql+: { image+: { repository: repository } } },
      // Default: `""`
      withTag(tag): { postgresql+: { image+: { tag: tag } } },
    },
    primary: {
      annotations: {
        // Default: `"writable fs is required"`
        withIgnoreCheckKubeLinterIoNoReadOnlyRootFs(ignoreCheckKubeLinterIoNoReadOnlyRootFs): { postgresql+: { primary+: { annotations+: { 'ignore-check.kube-linter.io/no-read-only-root-fs': ignoreCheckKubeLinterIoNoReadOnlyRootFs } } } },
      },
      containerSecurityContext: {
        capabilities: {
          // Transforms each element using the function f.
          mapDrop(f): { postgresql+: { primary+: { containerSecurityContext+: { capabilities+: { drop: std.map(f, super.drop) } } } } },
          withDrop(drop): { postgresql+: { primary+: { containerSecurityContext+: { capabilities+: { drop: if std.isArray(v=drop) then drop else [drop] } } } } },
          // **Note:** This function appends passed data to existing values
          withDropMixin(drop): { postgresql+: { primary+: { containerSecurityContext+: { capabilities+: { drop+: if std.isArray(v=drop) then drop else [drop] } } } } },
        },
        seccompProfile: {
          // Default: `"RuntimeDefault"`
          withType(type): { postgresql+: { primary+: { containerSecurityContext+: { seccompProfile+: { type: type } } } } },
        },
        // Default: `false`
        withAllowPrivilegeEscalation(allowPrivilegeEscalation): { postgresql+: { primary+: { containerSecurityContext+: { allowPrivilegeEscalation: allowPrivilegeEscalation } } } },
        withCapabilities(capabilities): { postgresql+: { primary+: { containerSecurityContext+: { capabilities: capabilities } } } },
        // **Note:** This function merges passed data with existing values
        withCapabilitiesMixin(capabilities): { postgresql+: { primary+: { containerSecurityContext+: { capabilities+: capabilities } } } },
        // Default: `true`
        withRunAsNonRoot(runAsNonRoot): { postgresql+: { primary+: { containerSecurityContext+: { runAsNonRoot: runAsNonRoot } } } },
        withSeccompProfile(seccompProfile): { postgresql+: { primary+: { containerSecurityContext+: { seccompProfile: seccompProfile } } } },
        // **Note:** This function merges passed data with existing values
        withSeccompProfileMixin(seccompProfile): { postgresql+: { primary+: { containerSecurityContext+: { seccompProfile+: seccompProfile } } } },
      },
      podSecurityContext: {
        seccompProfile: {
          // Default: `"RuntimeDefault"`
          withType(type): { postgresql+: { primary+: { podSecurityContext+: { seccompProfile+: { type: type } } } } },
        },
        // Default: `true`
        withRunAsNonRoot(runAsNonRoot): { postgresql+: { primary+: { podSecurityContext+: { runAsNonRoot: runAsNonRoot } } } },
        withSeccompProfile(seccompProfile): { postgresql+: { primary+: { podSecurityContext+: { seccompProfile: seccompProfile } } } },
        // **Note:** This function merges passed data with existing values
        withSeccompProfileMixin(seccompProfile): { postgresql+: { primary+: { podSecurityContext+: { seccompProfile+: seccompProfile } } } },
      },
      withAnnotations(annotations): { postgresql+: { primary+: { annotations: annotations } } },
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { postgresql+: { primary+: { annotations+: annotations } } },
      withContainerSecurityContext(containerSecurityContext): { postgresql+: { primary+: { containerSecurityContext: containerSecurityContext } } },
      // **Note:** This function merges passed data with existing values
      withContainerSecurityContextMixin(containerSecurityContext): { postgresql+: { primary+: { containerSecurityContext+: containerSecurityContext } } },
      withPodSecurityContext(podSecurityContext): { postgresql+: { primary+: { podSecurityContext: podSecurityContext } } },
      // **Note:** This function merges passed data with existing values
      withPodSecurityContextMixin(podSecurityContext): { postgresql+: { primary+: { podSecurityContext+: podSecurityContext } } },
    },
    service: {
      ports: {
        // Default: `"5432"`
        withPostgresql(postgresql): { postgresql+: { service+: { ports+: { postgresql: postgresql } } } },
      },
      withPorts(ports): { postgresql+: { service+: { ports: ports } } },
      // **Note:** This function merges passed data with existing values
      withPortsMixin(ports): { postgresql+: { service+: { ports+: ports } } },
    },
    withAuth(auth): { postgresql+: { auth: auth } },
    // **Note:** This function merges passed data with existing values
    withAuthMixin(auth): { postgresql+: { auth+: auth } },
    // Default: `false`
    withEnabled(enabled): { postgresql+: { enabled: enabled } },
    // Default bitnami/postgres image is not available anymore, see: https://github.com/bitnami/containers/issues/83267 for details. If you want to use a DB backed Kong installation with Postgres, provide your own image here.
    withImage(image): { postgresql+: { image: image } },
    // Default bitnami/postgres image is not available anymore, see: https://github.com/bitnami/containers/issues/83267 for details. If you want to use a DB backed Kong installation with Postgres, provide your own image here.
    //
    // **Note:** This function merges passed data with existing values
    withImageMixin(image): { postgresql+: { image+: image } },
    withPrimary(primary): { postgresql+: { primary: primary } },
    // **Note:** This function merges passed data with existing values
    withPrimaryMixin(primary): { postgresql+: { primary+: primary } },
    withService(service): { postgresql+: { service: service } },
    // **Note:** This function merges passed data with existing values
    withServiceMixin(service): { postgresql+: { service+: service } },
  },
  // Specify Kong proxy service configuration
  proxy: {
    http: {
      // Transforms each element using the function f.
      mapParameters(f): { proxy+: { http+: { parameters: std.map(f, super.parameters) } } },
      // Default: `8000`
      withContainerPort(containerPort): { proxy+: { http+: { containerPort: containerPort } } },
      // Enable plaintext HTTP listen for the proxy
      //
      // Default: `true`
      withEnabled(enabled): { proxy+: { http+: { enabled: enabled } } },
      // Set a nodePort which is available if service type is NodePort Additional listen parameters, e.g. "reuseport", "backlog=16384"
      withParameters(parameters): { proxy+: { http+: { parameters: if std.isArray(v=parameters) then parameters else [parameters] } } },
      // Set a nodePort which is available if service type is NodePort Additional listen parameters, e.g. "reuseport", "backlog=16384"
      //
      // **Note:** This function appends passed data to existing values
      withParametersMixin(parameters): { proxy+: { http+: { parameters+: if std.isArray(v=parameters) then parameters else [parameters] } } },
      // Set the servicePort: 0 to skip exposing in the service but still let the port open in container to allow https to http mapping for tls terminated at LB.
      //
      // Default: `80`
      withServicePort(servicePort): { proxy+: { http+: { servicePort: servicePort } } },
    },
    // Kong proxy ingress settings. to expose Kong outside the k8s cluster.
    ingress: {
      // Transforms each element using the function f.
      mapHosts(f): { proxy+: { ingress+: { hosts: std.map(f, super.hosts) } } },
      // To specify annotations or labels for the ingress, add them to the respective "annotations" or "labels" dictionaries below.
      withAnnotations(annotations): { proxy+: { ingress+: { annotations: annotations } } },
      // To specify annotations or labels for the ingress, add them to the respective "annotations" or "labels" dictionaries below.
      //
      // **Note:** This function merges passed data with existing values
      withAnnotationsMixin(annotations): { proxy+: { ingress+: { annotations+: annotations } } },
      // Enable/disable exposure using ingress.
      //
      // Default: `false`
      withEnabled(enabled): { proxy+: { ingress+: { enabled: enabled } } },
      // Ingress hostname
      withHostname(hostname): { proxy+: { ingress+: { hostname: hostname } } },
      // Ingress hosts. Use this instead of or in combination with hostname to specify multiple ingress host configurations
      withHosts(hosts): { proxy+: { ingress+: { hosts: if std.isArray(v=hosts) then hosts else [hosts] } } },
      // Ingress hosts. Use this instead of or in combination with hostname to specify multiple ingress host configurations
      //
      // **Note:** This function appends passed data to existing values
      withHostsMixin(hosts): { proxy+: { ingress+: { hosts+: if std.isArray(v=hosts) then hosts else [hosts] } } },
      withIngressClassName(ingressClassName): { proxy+: { ingress+: { ingressClassName: ingressClassName } } },
      withLabels(labels): { proxy+: { ingress+: { labels: labels } } },
      // **Note:** This function merges passed data with existing values
      withLabelsMixin(labels): { proxy+: { ingress+: { labels+: labels } } },
      // Ingress path (when used with hostname above).
      //
      // Default: `"/"`
      withPath(path): { proxy+: { ingress+: { path: path } } },
      // Each path in an Ingress is required to have a corresponding path type (when used with hostname above). (ImplementationSpecific/Exact/Prefix)
      //
      // Default: `"ImplementationSpecific"`
      withPathType(pathType): { proxy+: { ingress+: { pathType: pathType } } },
    },
    // If terminating TLS at the ELB, the following annotations can be used
    labels: {
      // Default: `"true"`
      withEnableMetrics(enableMetrics): { proxy+: { labels+: { 'enable-metrics': enableMetrics } } },
    },
    // Transforms each element using the function f.
    mapIpFamilies(f): { proxy+: { ipFamilies: std.map(f, super.ipFamilies) } },
    // Transforms each element using the function f.
    mapLoadBalancerSourceRanges(f): { proxy+: { loadBalancerSourceRanges: std.map(f, super.loadBalancerSourceRanges) } },
    // Transforms each element using the function f.
    mapStream(f): { proxy+: { stream: std.map(f, super.stream) } },
    tls: {
      // Transforms each element using the function f.
      mapParameters(f): { proxy+: { tls+: { parameters: std.map(f, super.parameters) } } },
      // Specify the Service's TLS port's appProtocol. This can be useful when integrating with external load balancers that require the `appProtocol` field to be set (e.g. GCP).
      //
      // Default: `""`
      withAppProtocol(appProtocol): { proxy+: { tls+: { appProtocol: appProtocol } } },
      // Default: `8443`
      withContainerPort(containerPort): { proxy+: { tls+: { containerPort: containerPort } } },
      // Enable HTTPS listen for the proxy
      //
      // Default: `true`
      withEnabled(enabled): { proxy+: { tls+: { enabled: enabled } } },
      // Set a target port for the TLS port in proxy service Set a nodePort which is available if service type is NodePort Additional listen parameters, e.g. "reuseport", "backlog=16384"
      withParameters(parameters): { proxy+: { tls+: { parameters: if std.isArray(v=parameters) then parameters else [parameters] } } },
      // Set a target port for the TLS port in proxy service Set a nodePort which is available if service type is NodePort Additional listen parameters, e.g. "reuseport", "backlog=16384"
      //
      // **Note:** This function appends passed data to existing values
      withParametersMixin(parameters): { proxy+: { tls+: { parameters+: if std.isArray(v=parameters) then parameters else [parameters] } } },
      // Default: `443`
      withServicePort(servicePort): { proxy+: { tls+: { servicePort: servicePort } } },
    },
    // To specify annotations or labels for the proxy service, add them to the respective "annotations" or "labels" dictionaries below.
    withAnnotations(annotations): { proxy+: { annotations: annotations } },
    // To specify annotations or labels for the proxy service, add them to the respective "annotations" or "labels" dictionaries below.
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { proxy+: { annotations+: annotations } },
    // Enable creating a Kubernetes service for the proxy
    //
    // Default: `true`
    withEnabled(enabled): { proxy+: { enabled: enabled } },
    withHttp(http): { proxy+: { http: http } },
    // **Note:** This function merges passed data with existing values
    withHttpMixin(http): { proxy+: { http+: http } },
    // Kong proxy ingress settings. to expose Kong outside the k8s cluster.
    withIngress(ingress): { proxy+: { ingress: ingress } },
    // Kong proxy ingress settings. to expose Kong outside the k8s cluster.
    //
    // **Note:** This function merges passed data with existing values
    withIngressMixin(ingress): { proxy+: { ingress+: ingress } },
    withIpFamilies(ipFamilies): { proxy+: { ipFamilies: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } },
    // **Note:** This function appends passed data to existing values
    withIpFamiliesMixin(ipFamilies): { proxy+: { ipFamilies+: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } },
    withIpFamilyPolicy(ipFamilyPolicy): { proxy+: { ipFamilyPolicy: ipFamilyPolicy } },
    // If terminating TLS at the ELB, the following annotations can be used
    withLabels(labels): { proxy+: { labels: labels } },
    // If terminating TLS at the ELB, the following annotations can be used
    //
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { proxy+: { labels+: labels } },
    // Default: `""`
    withLoadBalancerClass(loadBalancerClass): { proxy+: { loadBalancerClass: loadBalancerClass } },
    // Configures optional firewall rules and in the VPC network to only allow certain source ranges.
    withLoadBalancerSourceRanges(loadBalancerSourceRanges): { proxy+: { loadBalancerSourceRanges: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } },
    // Configures optional firewall rules and in the VPC network to only allow certain source ranges.
    //
    // **Note:** This function appends passed data to existing values
    withLoadBalancerSourceRangesMixin(loadBalancerSourceRanges): { proxy+: { loadBalancerSourceRanges+: if std.isArray(v=loadBalancerSourceRanges) then loadBalancerSourceRanges else [loadBalancerSourceRanges] } },
    // Override proxy Service name
    //
    // Default: `""`
    withNameOverride(nameOverride): { proxy+: { nameOverride: nameOverride } },
    // Define stream (TCP) listen To enable, remove "[]", uncomment the section below, and select your desired ports and parameters. Listens are dynamically named after their containerPort, e.g. "stream-9000" for the below. use a LoadBalancer Service due to limitations in current Kubernetes versions. To proxy both TCP and UDP with LoadBalancers, you must enable the udpProxy Service in the next section and place all UDP stream listen configuration under it.
    withStream(stream): { proxy+: { stream: if std.isArray(v=stream) then stream else [stream] } },
    // Define stream (TCP) listen To enable, remove "[]", uncomment the section below, and select your desired ports and parameters. Listens are dynamically named after their containerPort, e.g. "stream-9000" for the below. use a LoadBalancer Service due to limitations in current Kubernetes versions. To proxy both TCP and UDP with LoadBalancers, you must enable the udpProxy Service in the next section and place all UDP stream listen configuration under it.
    //
    // **Note:** This function appends passed data to existing values
    withStreamMixin(stream): { proxy+: { stream+: if std.isArray(v=stream) then stream else [stream] } },
    withTls(tls): { proxy+: { tls: tls } },
    // **Note:** This function merges passed data with existing values
    withTlsMixin(tls): { proxy+: { tls+: tls } },
    withTrafficDistribution(trafficDistribution): { proxy+: { trafficDistribution: trafficDistribution } },
    // Default: `"LoadBalancer"`
    withType(type): { proxy+: { type: type } },
  },
  // readinessProbe for Kong pods
  readinessProbe: {
    httpGet: {
      // Default: `"/status/ready"`
      withPath(path): { readinessProbe+: { httpGet+: { path: path } } },
      // Default: `"status"`
      withPort(port): { readinessProbe+: { httpGet+: { port: port } } },
      // Default: `"HTTP"`
      withScheme(scheme): { readinessProbe+: { httpGet+: { scheme: scheme } } },
    },
    // Default: `3`
    withFailureThreshold(failureThreshold): { readinessProbe+: { failureThreshold: failureThreshold } },
    withHttpGet(httpGet): { readinessProbe+: { httpGet: httpGet } },
    // **Note:** This function merges passed data with existing values
    withHttpGetMixin(httpGet): { readinessProbe+: { httpGet+: httpGet } },
    // Default: `5`
    withInitialDelaySeconds(initialDelaySeconds): { readinessProbe+: { initialDelaySeconds: initialDelaySeconds } },
    // Default: `10`
    withPeriodSeconds(periodSeconds): { readinessProbe+: { periodSeconds: periodSeconds } },
    // Default: `1`
    withSuccessThreshold(successThreshold): { readinessProbe+: { successThreshold: successThreshold } },
    // Default: `5`
    withTimeoutSeconds(timeoutSeconds): { readinessProbe+: { timeoutSeconds: timeoutSeconds } },
  },
  // securityContext for Kong pods.
  securityContext: {
    seccompProfile: {
      // Default: `"RuntimeDefault"`
      withType(type): { securityContext+: { seccompProfile+: { type: type } } },
    },
    withSeccompProfile(seccompProfile): { securityContext+: { seccompProfile: seccompProfile } },
    // **Note:** This function merges passed data with existing values
    withSeccompProfileMixin(seccompProfile): { securityContext+: { seccompProfile+: seccompProfile } },
  },
  serviceMonitor: {
    // Specifies whether ServiceMonitor for Prometheus operator should be created If you wish to gather metrics from a Kong instance with the proxy disabled (such as a hybrid control plane), see: https://github.com/Kong/charts/blob/main/charts/kong/README.md#prometheus-operator-integration
    //
    // Default: `false`
    withEnabled(enabled): { serviceMonitor+: { enabled: enabled } },
    // Default: `false`
    withTrustCRDsExist(trustCRDsExist): { serviceMonitor+: { trustCRDsExist: trustCRDsExist } },
  },
  // Specify Kong status listener configuration This listen is internal-only. It cannot be exposed through a service or ingress.
  status: {
    http: {
      // Transforms each element using the function f.
      mapParameters(f): { status+: { http+: { parameters: std.map(f, super.parameters) } } },
      // Default: `8100`
      withContainerPort(containerPort): { status+: { http+: { containerPort: containerPort } } },
      // Enable plaintext HTTP listen for the status listen
      //
      // Default: `true`
      withEnabled(enabled): { status+: { http+: { enabled: enabled } } },
      withParameters(parameters): { status+: { http+: { parameters: if std.isArray(v=parameters) then parameters else [parameters] } } },
      // **Note:** This function appends passed data to existing values
      withParametersMixin(parameters): { status+: { http+: { parameters+: if std.isArray(v=parameters) then parameters else [parameters] } } },
    },
    tls: {
      // Transforms each element using the function f.
      mapParameters(f): { status+: { tls+: { parameters: std.map(f, super.parameters) } } },
      // Default: `8543`
      withContainerPort(containerPort): { status+: { tls+: { containerPort: containerPort } } },
      // Enable HTTPS listen for the status listen Kong versions prior to 2.1 do not support TLS status listens. This setting must remain false on those versions
      //
      // Default: `false`
      withEnabled(enabled): { status+: { tls+: { enabled: enabled } } },
      withParameters(parameters): { status+: { tls+: { parameters: if std.isArray(v=parameters) then parameters else [parameters] } } },
      // **Note:** This function appends passed data to existing values
      withParametersMixin(parameters): { status+: { tls+: { parameters+: if std.isArray(v=parameters) then parameters else [parameters] } } },
    },
    // Default: `true`
    withEnabled(enabled): { status+: { enabled: enabled } },
    withHttp(http): { status+: { http: http } },
    // **Note:** This function merges passed data with existing values
    withHttpMixin(http): { status+: { http+: http } },
    withTls(tls): { status+: { tls: tls } },
    // **Note:** This function merges passed data with existing values
    withTlsMixin(tls): { status+: { tls+: tls } },
  },
  // Specify Kong UDP proxy service configuration Currently, LoadBalancer type Services are generally limited to a single transport protocol Multi-protocol Services are an alpha feature as of Kubernetes 1.20: https://kubernetes.io/docs/concepts/services-networking/service/#load-balancers-with-mixed-protocol-types You should enable this Service if you proxy UDP traffic, and configure UDP stream listens under it
  udpProxy: {
    // Transforms each element using the function f.
    mapIpFamilies(f): { udpProxy+: { ipFamilies: std.map(f, super.ipFamilies) } },
    // Transforms each element using the function f.
    mapStream(f): { udpProxy+: { stream: std.map(f, super.stream) } },
    // To specify annotations or labels for the proxy service, add them to the respective "annotations" or "labels" dictionaries below.
    withAnnotations(annotations): { udpProxy+: { annotations: annotations } },
    // To specify annotations or labels for the proxy service, add them to the respective "annotations" or "labels" dictionaries below.
    //
    // **Note:** This function merges passed data with existing values
    withAnnotationsMixin(annotations): { udpProxy+: { annotations+: annotations } },
    // Enable creating a Kubernetes service for UDP proxying
    //
    // Default: `false`
    withEnabled(enabled): { udpProxy+: { enabled: enabled } },
    withIpFamilies(ipFamilies): { udpProxy+: { ipFamilies: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } },
    // **Note:** This function appends passed data to existing values
    withIpFamiliesMixin(ipFamilies): { udpProxy+: { ipFamilies+: if std.isArray(v=ipFamilies) then ipFamilies else [ipFamilies] } },
    withIpFamilyPolicy(ipFamilyPolicy): { udpProxy+: { ipFamilyPolicy: ipFamilyPolicy } },
    withLabels(labels): { udpProxy+: { labels: labels } },
    // **Note:** This function merges passed data with existing values
    withLabelsMixin(labels): { udpProxy+: { labels+: labels } },
    withLoadBalancerClass(loadBalancerClass): { udpProxy+: { loadBalancerClass: loadBalancerClass } },
    // Define stream (UDP) listen To enable, remove "[]", uncomment the section below, and select your desired ports and parameters. Listens are dynamically named after their servicePort, e.g. "stream-9000" for the below.
    withStream(stream): { udpProxy+: { stream: if std.isArray(v=stream) then stream else [stream] } },
    // Define stream (UDP) listen To enable, remove "[]", uncomment the section below, and select your desired ports and parameters. Listens are dynamically named after their servicePort, e.g. "stream-9000" for the below.
    //
    // **Note:** This function appends passed data to existing values
    withStreamMixin(stream): { udpProxy+: { stream+: if std.isArray(v=stream) then stream else [stream] } },
    withTrafficDistribution(trafficDistribution): { udpProxy+: { trafficDistribution: trafficDistribution } },
    // Default: `"LoadBalancer"`
    withType(type): { udpProxy+: { type: type } },
  },
  waitImage: {
    // Wait for the database to come online before starting Kong or running migrations If Kong is to access the database through a service mesh that injects a sidecar to Kong's container, this must be disabled. Otherwise there'll be a deadlock: InitContainer waiting for DB access that requires the sidecar, and the sidecar waiting for InitContainers to finish.
    //
    // Default: `true`
    withEnabled(enabled): { waitImage+: { enabled: enabled } },
    // Optionally specify an image that provides bash for pre-migration database checks. If none is specified, the chart uses the Kong image. The official Kong images provide bash
    //
    // Default: `"IfNotPresent"`
    withPullPolicy(pullPolicy): { waitImage+: { pullPolicy: pullPolicy } },
  },
  // Specify Kong admin API service and listener configuration
  withAdmin(admin): { admin: admin },
  // Specify Kong admin API service and listener configuration
  //
  // **Note:** This function merges passed data with existing values
  withAdminMixin(admin): { admin+: admin },
  // Enable autoscaling using HorizontalPodAutoscaler When configuring an HPA, you must set resource requests on all containers via "resources" and, if using the controller, "ingressController.resources" in values.yaml
  withAutoscaling(autoscaling): { autoscaling: autoscaling },
  // Enable autoscaling using HorizontalPodAutoscaler When configuring an HPA, you must set resource requests on all containers via "resources" and, if using the controller, "ingressController.resources" in values.yaml
  //
  // **Note:** This function merges passed data with existing values
  withAutoscalingMixin(autoscaling): { autoscaling+: autoscaling },
  withCertificates(certificates): { certificates: certificates },
  // **Note:** This function merges passed data with existing values
  withCertificatesMixin(certificates): { certificates+: certificates },
  // The cluster service cannot be exposed through an Ingress, as it must perform TLS client validation directly and is not compatible with TLS-terminating proxies. If you need to expose it externally, you must use "type: LoadBalancer" and use a TCP-only load balancer (check your Kubernetes provider's documentation, as the configuration required for this varies).
  withCluster(cluster): { cluster: cluster },
  // Name the kong hybrid cluster CA certificate secret
  //
  // Default: `""`
  withClusterCaSecretName(clusterCaSecretName): { clusterCaSecretName: clusterCaSecretName },
  // The cluster service cannot be exposed through an Ingress, as it must perform TLS client validation directly and is not compatible with TLS-terminating proxies. If you need to expose it externally, you must use "type: LoadBalancer" and use a TCP-only load balancer (check your Kubernetes provider's documentation, as the configuration required for this varies).
  //
  // **Note:** This function merges passed data with existing values
  withClusterMixin(cluster): { cluster+: cluster },
  withClustertelemetry(clustertelemetry): { clustertelemetry: clustertelemetry },
  // **Note:** This function merges passed data with existing values
  withClustertelemetryMixin(clustertelemetry): { clustertelemetry+: clustertelemetry },
  // securityContext for containers. Set containerSecurityContext.enabled=false for OpenShift, where the platform automatically assigns UIDs/GIDs via Security Context Constraints (SCC).
  withContainerSecurityContext(containerSecurityContext): { containerSecurityContext: containerSecurityContext },
  // securityContext for containers. Set containerSecurityContext.enabled=false for OpenShift, where the platform automatically assigns UIDs/GIDs via Security Context Constraints (SCC).
  //
  // **Note:** This function merges passed data with existing values
  withContainerSecurityContextMixin(containerSecurityContext): { containerSecurityContext+: containerSecurityContext },
  // Kong's configuration for DB-less mode and not as an Ingress Controller.
  withDblessConfig(dblessConfig): { dblessConfig: dblessConfig },
  // Kong's configuration for DB-less mode and not as an Ingress Controller.
  //
  // **Note:** This function merges passed data with existing values
  withDblessConfigMixin(dblessConfig): { dblessConfig+: dblessConfig },
  withDeployment(deployment): { deployment: deployment },
  // Annotations to be added to Kong deployment
  withDeploymentAnnotations(deploymentAnnotations): { deploymentAnnotations: deploymentAnnotations },
  // Annotations to be added to Kong deployment
  //
  // **Note:** This function merges passed data with existing values
  withDeploymentAnnotationsMixin(deploymentAnnotations): { deploymentAnnotations+: deploymentAnnotations },
  // **Note:** This function merges passed data with existing values
  withDeploymentMixin(deployment): { deployment+: deployment },
  // Toggle Kong Enterprise features on or off RBAC and SMTP configuration have additional options that must all be set together Other settings should be added to the "env" settings below
  withEnterprise(enterprise): { enterprise: enterprise },
  // Toggle Kong Enterprise features on or off RBAC and SMTP configuration have additional options that must all be set together Other settings should be added to the "env" settings below
  //
  // **Note:** This function merges passed data with existing values
  withEnterpriseMixin(enterprise): { enterprise+: enterprise },
  // Specify Kong configuration This chart takes all entries defined under `.env` and transforms them into into `KONG_*` environment variables for Kong containers. Their names here should match the names used in https://github.com/Kong/kong/blob/master/kong.conf.default See https://docs.konghq.com/latest/configuration also for additional details Values here take precedence over values from other sections of values.yaml, e.g. setting pg_user here will override the value normally set when postgresql.enabled is set below. In general, you should not set values here if they are set elsewhere.
  withEnv(env): { env: env },
  // Load all ConfigMap or Secret keys as environment variables: https://kubernetes.io/docs/tasks/configure-pod-container/configure-pod-configmap/#configure-all-key-value-pairs-in-a-configmap-as-container-environment-variables
  withEnvFrom(envFrom): { envFrom: if std.isArray(v=envFrom) then envFrom else [envFrom] },
  // Load all ConfigMap or Secret keys as environment variables: https://kubernetes.io/docs/tasks/configure-pod-container/configure-pod-configmap/#configure-all-key-value-pairs-in-a-configmap-as-container-environment-variables
  //
  // **Note:** This function appends passed data to existing values
  withEnvFromMixin(envFrom): { envFrom+: if std.isArray(v=envFrom) then envFrom else [envFrom] },
  // Specify Kong configuration This chart takes all entries defined under `.env` and transforms them into into `KONG_*` environment variables for Kong containers. Their names here should match the names used in https://github.com/Kong/kong/blob/master/kong.conf.default See https://docs.konghq.com/latest/configuration also for additional details Values here take precedence over values from other sections of values.yaml, e.g. setting pg_user here will override the value normally set when postgresql.enabled is set below. In general, you should not set values here if they are set elsewhere.
  //
  // **Note:** This function merges passed data with existing values
  withEnvMixin(env): { env+: env },
  withExtraConfigMaps(extraConfigMaps): { extraConfigMaps: if std.isArray(v=extraConfigMaps) then extraConfigMaps else [extraConfigMaps] },
  // **Note:** This function appends passed data to existing values
  withExtraConfigMapsMixin(extraConfigMaps): { extraConfigMaps+: if std.isArray(v=extraConfigMaps) then extraConfigMaps else [extraConfigMaps] },
  // This section can be used to configure some extra labels that will be added to each Kubernetes object generated.
  withExtraLabels(extraLabels): { extraLabels: extraLabels },
  // This section can be used to configure some extra labels that will be added to each Kubernetes object generated.
  //
  // **Note:** This function merges passed data with existing values
  withExtraLabelsMixin(extraLabels): { extraLabels+: extraLabels },
  withExtraObjects(extraObjects): { extraObjects: if std.isArray(v=extraObjects) then extraObjects else [extraObjects] },
  // **Note:** This function appends passed data to existing values
  withExtraObjectsMixin(extraObjects): { extraObjects+: if std.isArray(v=extraObjects) then extraObjects else [extraObjects] },
  withExtraSecrets(extraSecrets): { extraSecrets: if std.isArray(v=extraSecrets) then extraSecrets else [extraSecrets] },
  // **Note:** This function appends passed data to existing values
  withExtraSecretsMixin(extraSecrets): { extraSecrets+: if std.isArray(v=extraSecrets) then extraSecrets else [extraSecrets] },
  // Google Cloud Marketplace consumption tracking. When enabled (or auto-detected on a GKE/GCP cluster), the goog-partner-solution label required by Google Cloud Marketplace metering is added to Kong Pod templates. Set to true/false to force behavior; leave unset (null) to auto-detect GKE by listing cluster Nodes.
  withGcp(gcp): { gcp: gcp },
  // Google Cloud Marketplace consumption tracking. When enabled (or auto-detected on a GKE/GCP cluster), the goog-partner-solution label required by Google Cloud Marketplace metering is added to Kong Pod templates. Set to true/false to force behavior; leave unset (null) to auto-detect GKE by listing cluster Nodes.
  //
  // **Note:** This function merges passed data with existing values
  withGcpMixin(gcp): { gcp+: gcp },
  // Specify Kong's Docker image and repository details here
  withImage(image): { image: image },
  // Specify Kong's Docker image and repository details here
  //
  // **Note:** This function merges passed data with existing values
  withImageMixin(image): { image+: image },
  // Kong Ingress Controller's primary purpose is to satisfy Ingress resources created in k8s. It uses CRDs for more fine grained control over routing and for Kong specific configuration.
  withIngressController(ingressController): { ingressController: ingressController },
  // Kong Ingress Controller's primary purpose is to satisfy Ingress resources created in k8s. It uses CRDs for more fine grained control over routing and for Kong specific configuration.
  //
  // **Note:** This function merges passed data with existing values
  withIngressControllerMixin(ingressController): { ingressController+: ingressController },
  // Resources for initContainers (clear-stale-pid) If not specified, defaults to the main container resources defined above
  withInitContainerResources(initContainerResources): { initContainerResources: initContainerResources },
  // Resources for initContainers (clear-stale-pid) If not specified, defaults to the main container resources defined above
  //
  // **Note:** This function merges passed data with existing values
  withInitContainerResourcesMixin(initContainerResources): { initContainerResources+: initContainerResources },
  // Proxy container lifecycle hooks
  withLifecycle(lifecycle): { lifecycle: lifecycle },
  // Proxy container lifecycle hooks
  //
  // **Note:** This function merges passed data with existing values
  withLifecycleMixin(lifecycle): { lifecycle+: lifecycle },
  // livenessProbe for Kong pods
  withLivenessProbe(livenessProbe): { livenessProbe: livenessProbe },
  // livenessProbe for Kong pods
  //
  // **Note:** This function merges passed data with existing values
  withLivenessProbeMixin(livenessProbe): { livenessProbe+: livenessProbe },
  withManager(manager): { manager: manager },
  // **Note:** This function merges passed data with existing values
  withManagerMixin(manager): { manager+: manager },
  // Enable/disable migration jobs, and set annotations for them
  withMigrations(migrations): { migrations: migrations },
  // Enable/disable migration jobs, and set annotations for them
  //
  // **Note:** This function merges passed data with existing values
  withMigrationsMixin(migrations): { migrations+: migrations },
  // Node labels for pod assignment
  withNodeSelector(nodeSelector): { nodeSelector: nodeSelector },
  // Node labels for pod assignment
  //
  // **Note:** This function merges passed data with existing values
  withNodeSelectorMixin(nodeSelector): { nodeSelector+: nodeSelector },
  // Custom Kong plugins can be loaded into Kong by mounting the plugin code into the file-system of Kong container. The plugin code should be present in ConfigMap or Secret inside the same namespace as Kong is being installed. The `name` property refers to the name of the ConfigMap or Secret itself, while the pluginName refers to the name of the plugin as it appears in Kong. Subdirectories (which are optional) require separate ConfigMaps/Secrets. "path" indicates their directory under the main plugin directory: the example below will mount the contents of kong-plugin-rewriter-migrations at "/opt/kong/rewriter/migrations".
  withPlugins(plugins): { plugins: plugins },
  // Custom Kong plugins can be loaded into Kong by mounting the plugin code into the file-system of Kong container. The plugin code should be present in ConfigMap or Secret inside the same namespace as Kong is being installed. The `name` property refers to the name of the ConfigMap or Secret itself, while the pluginName refers to the name of the plugin as it appears in Kong. Subdirectories (which are optional) require separate ConfigMaps/Secrets. "path" indicates their directory under the main plugin directory: the example below will mount the contents of kong-plugin-rewriter-migrations at "/opt/kong/rewriter/migrations".
  //
  // **Note:** This function merges passed data with existing values
  withPluginsMixin(plugins): { plugins+: plugins },
  // Annotation to be added to Kong pods
  withPodAnnotations(podAnnotations): { podAnnotations: podAnnotations },
  // Annotation to be added to Kong pods
  //
  // **Note:** This function merges passed data with existing values
  withPodAnnotationsMixin(podAnnotations): { podAnnotations+: podAnnotations },
  // Kong Pod Disruption Budget
  withPodDisruptionBudget(podDisruptionBudget): { podDisruptionBudget: podDisruptionBudget },
  // Kong Pod Disruption Budget
  //
  // **Note:** This function merges passed data with existing values
  withPodDisruptionBudgetMixin(podDisruptionBudget): { podDisruptionBudget+: podDisruptionBudget },
  // Labels to be added to Kong pods
  withPodLabels(podLabels): { podLabels: podLabels },
  // Labels to be added to Kong pods
  //
  // **Note:** This function merges passed data with existing values
  withPodLabelsMixin(podLabels): { podLabels+: podLabels },
  withPodSecurityPolicy(podSecurityPolicy): { podSecurityPolicy: podSecurityPolicy },
  // **Note:** This function merges passed data with existing values
  withPodSecurityPolicyMixin(podSecurityPolicy): { podSecurityPolicy+: podSecurityPolicy },
  withPortal(portal): { portal: portal },
  // **Note:** This function merges passed data with existing values
  withPortalMixin(portal): { portal+: portal },
  withPortalapi(portalapi): { portalapi: portalapi },
  // **Note:** This function merges passed data with existing values
  withPortalapiMixin(portalapi): { portalapi+: portalapi },
  withPostgresql(postgresql): { postgresql: postgresql },
  // **Note:** This function merges passed data with existing values
  withPostgresqlMixin(postgresql): { postgresql+: postgresql },
  // Default: `""`
  withPriorityClassName(priorityClassName): { priorityClassName: priorityClassName },
  // Specify Kong proxy service configuration
  withProxy(proxy): { proxy: proxy },
  // Specify Kong proxy service configuration
  //
  // **Note:** This function merges passed data with existing values
  withProxyMixin(proxy): { proxy+: proxy },
  // readinessProbe for Kong pods
  withReadinessProbe(readinessProbe): { readinessProbe: readinessProbe },
  // readinessProbe for Kong pods
  //
  // **Note:** This function merges passed data with existing values
  withReadinessProbeMixin(readinessProbe): { readinessProbe+: readinessProbe },
  // Kong pod count. It has no effect when autoscaling.enabled is set to true
  //
  // Default: `1`
  withReplicaCount(replicaCount): { replicaCount: replicaCount },
  // If you want to specify resources, uncomment the following lines, adjust them as necessary, and remove the curly braces after 'resources:'.
  withResources(resources): { resources: resources },
  // If you want to specify resources, uncomment the following lines, adjust them as necessary, and remove the curly braces after 'resources:'.
  //
  // **Note:** This function merges passed data with existing values
  withResourcesMixin(resources): { resources+: resources },
  // If your development cycle preinstalls the plugin as part of the image, this appends them to the plugins env var Inject specified secrets as a volume in Kong Container at path /etc/secrets/{secret-name}/ This can be used to override default SSL certificates. Be aware that the secret name will be used verbatim, and that certain types of punctuation (e.g. `.`) can cause issues. Example configuration
  withSecretVolumes(secretVolumes): { secretVolumes: if std.isArray(v=secretVolumes) then secretVolumes else [secretVolumes] },
  // If your development cycle preinstalls the plugin as part of the image, this appends them to the plugins env var Inject specified secrets as a volume in Kong Container at path /etc/secrets/{secret-name}/ This can be used to override default SSL certificates. Be aware that the secret name will be used verbatim, and that certain types of punctuation (e.g. `.`) can cause issues. Example configuration
  //
  // **Note:** This function appends passed data to existing values
  withSecretVolumesMixin(secretVolumes): { secretVolumes+: if std.isArray(v=secretVolumes) then secretVolumes else [secretVolumes] },
  // securityContext for Kong pods.
  withSecurityContext(securityContext): { securityContext: securityContext },
  // securityContext for Kong pods.
  //
  // **Note:** This function merges passed data with existing values
  withSecurityContextMixin(securityContext): { securityContext+: securityContext },
  withServiceMonitor(serviceMonitor): { serviceMonitor: serviceMonitor },
  // **Note:** This function merges passed data with existing values
  withServiceMonitorMixin(serviceMonitor): { serviceMonitor+: serviceMonitor },
  // Specify Kong status listener configuration This listen is internal-only. It cannot be exposed through a service or ingress.
  withStatus(status): { status: status },
  // Specify Kong status listener configuration This listen is internal-only. It cannot be exposed through a service or ingress.
  //
  // **Note:** This function merges passed data with existing values
  withStatusMixin(status): { status+: status },
  // Sets the termination grace period for pods spawned by the Kubernetes Deployment.
  //
  // Default: `30`
  withTerminationGracePeriodSeconds(terminationGracePeriodSeconds): { terminationGracePeriodSeconds: terminationGracePeriodSeconds },
  // Tolerations for pod assignment
  withTolerations(tolerations): { tolerations: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // Tolerations for pod assignment
  //
  // **Note:** This function appends passed data to existing values
  withTolerationsMixin(tolerations): { tolerations+: if std.isArray(v=tolerations) then tolerations else [tolerations] },
  // Specify Kong UDP proxy service configuration Currently, LoadBalancer type Services are generally limited to a single transport protocol Multi-protocol Services are an alpha feature as of Kubernetes 1.20: https://kubernetes.io/docs/concepts/services-networking/service/#load-balancers-with-mixed-protocol-types You should enable this Service if you proxy UDP traffic, and configure UDP stream listens under it
  withUdpProxy(udpProxy): { udpProxy: udpProxy },
  // Specify Kong UDP proxy service configuration Currently, LoadBalancer type Services are generally limited to a single transport protocol Multi-protocol Services are an alpha feature as of Kubernetes 1.20: https://kubernetes.io/docs/concepts/services-networking/service/#load-balancers-with-mixed-protocol-types You should enable this Service if you proxy UDP traffic, and configure UDP stream listens under it
  //
  // **Note:** This function merges passed data with existing values
  withUdpProxyMixin(udpProxy): { udpProxy+: udpProxy },
  // update strategy
  withUpdateStrategy(updateStrategy): { updateStrategy: updateStrategy },
  // update strategy
  //
  // **Note:** This function merges passed data with existing values
  withUpdateStrategyMixin(updateStrategy): { updateStrategy+: updateStrategy },
  withWaitImage(waitImage): { waitImage: waitImage },
  // **Note:** This function merges passed data with existing values
  withWaitImageMixin(waitImage): { waitImage+: waitImage },
}
