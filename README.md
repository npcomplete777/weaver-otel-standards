# Enterprise OpenTelemetry Registry

> Centralized semantic conventions, golden configurations, and standards for enterprise-wide OpenTelemetry adoption.

[![Registry Status](https://img.shields.io/badge/registry-9%20files-green)](registry/)
[![Documentation](https://img.shields.io/badge/docs-complete-blue)](docs/)

## 🎯 Purpose

Establish standardized telemetry across the enterprise by providing:
- **Semantic Conventions**: Standard attributes, metrics, spans for all services
- **Golden Configurations**: Production-ready OTEL Collector configs
- **Self-Service Tools**: Templates and generators for teams
- **Governance**: Lightweight approval process with platform engineering oversight

## 🚀 Quick Start

### For Service Teams
```bash
# 1. Review conventions
cat docs/conventions/README.md

# 2. Follow onboarding guide
cat docs/onboarding/getting-started.md

# 3. Use golden config
cp golden-configs/receivers/base-collector-config.yaml ./config.yaml
```

### For Platform Engineers
```bash
# 1. Validate registry
weaver registry check -r registry

# 2. Generate receiver code
weaver registry generate --registry=registry --templates=templates/registry/codegen airflow

# 3. Create new receiver template
./scripts/generate-receiver-template.sh your-system
```

## 📁 Repository Structure
```
├── registry/                      # Semantic convention definitions
│   ├── semantic_conventions/     # Core conventions (customer, app)
│   ├── resources/                # Resource attributes (k8s, deployment)
│   ├── spans/                    # Trace/span conventions (HTTP, DB)
│   ├── receivers/                # Standard receivers (Prometheus, hostmetrics)
│   ├── airflow/                  # Custom Airflow metrics
│   ├── databricks/               # Custom Databricks metrics
│   └── cockroachdb/              # Custom CockroachDB metrics
├── golden-configs/               # Production collector configs
├── docs/                         # Complete documentation
├── templates/                    # Code generation templates
├── scripts/                      # Self-service automation
└── output/                       # Generated code artifacts
```

## 📊 Current Coverage

### Semantic Conventions
- ✅ Customer & App resource attributes
- ✅ Kubernetes & deployment infrastructure
- ✅ HTTP service spans
- ✅ Database operation spans

### Receivers
**Standard:**
- ✅ Prometheus (pod scraping)
- ✅ Hostmetrics (CPU, memory, filesystem, network)
- ✅ MongoDB Atlas (cluster, database metrics)

**Custom:**
- ✅ Airflow (DAG execution, pool slots)
- ✅ Databricks (job runs, cluster metrics)
- ✅ CockroachDB (connections, storage, statements)

### Golden Configurations
- ✅ Base collector config (Prometheus + hostmetrics + OTLP → Coralogix)

## 🛠️ Self-Service Tools

### Create New Receiver
```bash
./scripts/generate-receiver-template.sh snowflake
# Edit registry/snowflake/metrics.yaml
# Add to registry_manifest.yaml
weaver registry check -r registry
```

### Validate Registry
```bash
weaver registry check -r registry
```

### Generate Code Artifacts
```bash
weaver registry generate \
  --registry=registry \
  --templates=templates/registry/codegen \
  --output=output/your-receiver \
  your-receiver
```

## 📚 Documentation

- [Main Documentation](docs/README.md)
- [Semantic Conventions Guide](docs/conventions/README.md)
- [Getting Started (Service Teams)](docs/onboarding/getting-started.md)
- [Custom Receiver Development](docs/conventions/custom-receivers.md)
- [Collector Configuration](docs/golden_configs/collector-configuration.md)
- [Governance Model](docs/GOVERNANCE.md)

## 🔄 Contributing

1. Create branch: `git checkout -b convention/your-change`
2. Make changes in `registry/`
3. Validate: `weaver registry check -r registry`
4. Update docs if needed
5. Submit PR
6. Platform team reviews within 2 business days

See [GOVERNANCE.md](docs/GOVERNANCE.md) for details.

## 🏗️ CI/CD

GitLab CI automatically:
- ✅ Validates registry on all PRs
- ✅ Generates artifacts on main branch
- ✅ Publishes documentation
- ✅ Tags releases

## 💬 Support

- **Issues**: GitHub Issues in this repository
- **Questions**: #observability Slack channel
- **Office Hours**: Wednesdays 2-3pm MT
- **On-Call**: PagerDuty "Platform Engineering"

## 📈 Roadmap

- [ ] Add Snowflake receiver conventions
- [ ] Expand span conventions (gRPC, messaging)
- [ ] Create processor golden configs (sampling, filtering)
- [ ] Build web portal for convention browsing
- [ ] Add log semantic conventions
- [ ] Integration with CI/CD for auto-validation

## 📄 License

Internal use only - Enterprise proprietary.

---

**Maintained by Platform Engineering** | Last updated: December 2025
