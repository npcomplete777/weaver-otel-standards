# Enterprise OpenTelemetry Standards Documentation

## Quick Links

- [Semantic Conventions](conventions/README.md)
- [Getting Started Guide](onboarding/getting-started.md)
- [Custom Receiver Development](conventions/custom-receivers.md)
- [Collector Configuration](golden_configs/collector-configuration.md)

## Repository Structure
```
├── registry/                   # Semantic convention definitions
│   ├── resources/             # Resource attribute conventions
│   ├── spans/                 # Span/trace conventions
│   ├── receivers/             # Standard receiver conventions
│   ├── airflow/               # Custom Airflow metrics
│   ├── databricks/            # Custom Databricks metrics
│   └── cockroachdb/           # Custom CockroachDB metrics
├── golden-configs/            # Production-ready collector configs
│   └── receivers/             # Receiver-specific configurations
├── docs/                      # Documentation
│   ├── conventions/           # Convention guides
│   ├── onboarding/            # Onboarding documentation
│   └── golden_configs/        # Config documentation
├── templates/                 # Code generation templates
└── output/                    # Generated code artifacts
```

## For Service Teams

Start here: [Getting Started Guide](onboarding/getting-started.md)

## For Platform Engineers

- Review [Custom Receiver Development](conventions/custom-receivers.md)
- Check [Collector Configuration Guide](golden_configs/collector-configuration.md)

## Contributing

Submit PRs to add new conventions or update golden configs.
Review process: Platform Engineering team approval required.
