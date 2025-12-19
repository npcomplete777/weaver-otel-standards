# Custom Receiver Development Guide

## Building Custom Receivers

### Overview
Custom receivers extend OTEL Collector to scrape metrics from proprietary or specialized systems.

Current custom receivers:
- **Airflow**: DAG execution metrics
- **Databricks**: Job and cluster metrics  
- **CockroachDB**: Database performance metrics

### Development Workflow

#### 1. Define Metrics in Registry
```yaml
# registry/your-system/metrics.yaml
groups:
  - id: your_system.attributes
    type: attribute_group
    stability: alpha
    brief: "Your system attributes"
    attributes:
      - id: resource.id
        type: string
        stability: alpha
        brief: "Resource identifier"
        examples: ["resource-123"]

  - id: your_system.metric.name
    metric_name: your_system.metric.name
    type: metric
    stability: alpha
    brief: "Your metric description"
    unit: "{unit}"
    instrument: gauge
    attributes:
      - ref: resource.id
```

#### 2. Generate Boilerplate
```bash
# Generate metadata.yaml and Go code
weaver registry generate \
  --registry=registry \
  --templates=templates/registry/codegen \
  your-system
```

#### 3. Implement Receiver Logic

Generated files:
- `metadata.yaml`: Metric definitions
- `metrics_gen.go`: Metric recording helpers
- `attributes_gen.go`: Attribute constants
- `factory_gen.go`: Factory boilerplate

Implement scraping logic in your receiver.

#### 4. Test & Validate
```bash
# Validate registry
weaver registry check -r registry

# Test receiver locally
otelcol --config=test-config.yaml
```

### Best Practices

1. **Stability**: Start with `alpha`, promote to `stable` after testing
2. **Naming**: Follow OTEL semantic convention naming patterns
3. **Attributes**: Reuse standard attributes where possible
4. **Units**: Use standard units (s, ms, By, {items})
5. **Instruments**: Choose appropriate instrument type
   - `gauge`: Current value (connections, temperature)
   - `counter`: Monotonic increasing (requests, bytes)
   - `updowncounter`: Can increase/decrease (queue depth)
   - `histogram`: Distribution (latency, size)

### Example: Minimal Receiver

See `output/airflow/` for generated reference implementation.
