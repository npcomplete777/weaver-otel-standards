# OTEL Collector Golden Configurations

## Overview
Golden configurations are vetted, production-ready collector configs that follow enterprise best practices.

## Base Configuration

**File**: `golden-configs/receivers/base-collector-config.yaml`

### Included Components

#### Receivers
- **prometheus**: Kubernetes pod scraping
- **hostmetrics**: Node-level system metrics
- **otlp**: Application traces and metrics

#### Processors
- **resource**: Add standard resource attributes
- **batch**: Batch telemetry for efficiency
- **memory_limiter**: Prevent OOM conditions

#### Exporters
- **coralogix**: Primary telemetry backend
- **debug**: Troubleshooting export

### Customization Guide

#### 1. Add Custom Receivers
```yaml
receivers:
  # Add your custom receiver
  airflow:
    endpoint: http://airflow-webserver:8080
    collection_interval: 60s
```

#### 2. Modify Resource Attributes
```yaml
processors:
  resource:
    attributes:
      - key: service.name
        value: "your-service"
        action: upsert
      - key: custom.attribute
        value: "custom-value"
        action: insert
```

#### 3. Adjust Pipeline
```yaml
service:
  pipelines:
    metrics:
      receivers: [prometheus, hostmetrics, airflow]  # Added airflow
      processors: [memory_limiter, resource, batch]
      exporters: [coralogix]
```

### Environment Variables

Required:
- `CORALOGIX_PRIVATE_KEY`: Coralogix API key
- `APP_NAME`: Application identifier
- `SUBSYSTEM_NAME`: Subsystem identifier
- `ENVIRONMENT`: Deployment environment
- `K8S_CLUSTER_NAME`: Kubernetes cluster name
- `K8S_NAMESPACE_NAME`: Kubernetes namespace

### Deployment Patterns

#### Kubernetes DaemonSet (Node Metrics)
Deploy one collector per node for hostmetrics collection.

#### Kubernetes Deployment (Application Metrics)
Deploy as service for application-level telemetry aggregation.

#### Sidecar Pattern
Deploy collector as sidecar for per-pod telemetry.

See deployment examples in `examples/kubernetes/`.
