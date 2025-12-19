# Enterprise OpenTelemetry Semantic Conventions

## Overview
This registry provides standardized telemetry conventions for the enterprise, ensuring consistency across all services and platforms.

## Convention Categories

### 1. Resource Conventions
- **Deployment**: Environment, region, availability zone
- **Kubernetes**: Cluster, namespace, pod, deployment identifiers

### 2. Span Conventions
- **HTTP Services**: Request/response attributes for API services
- **Database Operations**: Standard database span attributes

### 3. Metric Conventions
- **Standard Receivers**: Prometheus, hostmetrics, MongoDB Atlas
- **Custom Receivers**: Airflow, Databricks, CockroachDB

## Usage
All conventions are defined in `registry/` and validated using Weaver.

See [Onboarding Guide](../onboarding/getting-started.md) for implementation details.
