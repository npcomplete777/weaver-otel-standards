# Getting Started with Enterprise OTEL Standards

## For Service Teams

### 1. Choose Your Instrumentation Type

#### Application Instrumentation
- Use OTEL SDKs for your language (Go, Python, Java, Node.js)
- Reference standard span conventions in `registry/spans/`
- Apply standard resource attributes from `registry/resources/`

#### Infrastructure Monitoring
- Deploy OTEL Collector using golden configs
- Use `golden-configs/receivers/base-collector-config.yaml` as baseline
- Customize for your specific needs

### 2. Standard Resource Attributes (Required)

All services MUST include these resource attributes:
```yaml
resource:
  attributes:
    - deployment.environment: "production|staging|development"
    - k8s.cluster.name: "your-cluster-name"
    - k8s.namespace.name: "your-namespace"
    - app.name: "your-service-name"
    - app.version: "1.0.0"
```

### 3. Quick Start: Deploy OTEL Collector
```bash
# 1. Copy golden config
cp golden-configs/receivers/base-collector-config.yaml ./otel-collector-config.yaml

# 2. Set environment variables
export CORALOGIX_PRIVATE_KEY="your-key"
export APP_NAME="your-service"
export SUBSYSTEM_NAME="your-subsystem"
export ENVIRONMENT="production"
export K8S_CLUSTER_NAME="prod-cluster-01"
export K8S_NAMESPACE_NAME="default"

# 3. Deploy collector
kubectl apply -f your-collector-manifest.yaml
```

### 4. Custom Receiver Integration

If you need custom receivers (Airflow, Databricks, etc.):

1. Reference metric definitions in `registry/airflow/metrics.yaml`
2. Build receiver using OTEL Collector builder
3. Use generated `metadata.yaml` in your receiver implementation

### 5. Validation

Validate your telemetry data includes required attributes:
- Check Coralogix for proper resource attribute tagging
- Verify metrics match registry definitions
- Confirm span attributes follow conventions

## Support

- **Registry Issues**: Submit PR to this repository
- **Collector Issues**: Contact Platform Engineering team
- **Questions**: #observability Slack channel
