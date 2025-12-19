# Governance Model

## Overview
This registry follows a **lightweight approval model** with platform engineering oversight and self-service capabilities for teams.

## Roles & Responsibilities

### Platform Engineering Team
- **Registry Maintainers**: Approve convention changes
- **Golden Config Owners**: Maintain collector configurations
- **Support**: Help teams with integration issues

### Service Teams
- **Convention Adopters**: Implement standard conventions
- **Contributors**: Propose new conventions via PR
- **Validators**: Test conventions in their services

## Change Process

### 1. Adding New Conventions
```mermaid
graph LR
    A[Team identifies need] --> B[Create PR with convention]
    B --> C[Platform team reviews]
    C --> D{Approved?}
    D -->|Yes| E[Merge & publish]
    D -->|No| F[Request changes]
    F --> B
```

**Steps:**
1. Create branch: `git checkout -b convention/your-system-metrics`
2. Add convention YAML in `registry/`
3. Update `registry/registry_manifest.yaml`
4. Run validation: `weaver registry check -r registry`
5. Submit PR with description
6. Platform team reviews within 2 business days
7. Merge and regenerate artifacts

### 2. Modifying Existing Conventions

**Stability Levels:**
- `alpha`: Breaking changes allowed
- `stable`: Breaking changes require deprecation period (30 days)
- `deprecated`: Scheduled for removal

**Process:**
- Submit PR with justification
- For `stable` conventions: Add deprecation notice first
- Update documentation
- Notify affected teams via Slack

### 3. Golden Config Updates

**Low-risk changes** (auto-approved):
- Resource attribute additions
- Processor tuning
- Documentation updates

**High-risk changes** (require review):
- Receiver additions/removals
- Exporter changes
- Pipeline modifications

## Version Control

### Semantic Versioning
Registry follows semver: `MAJOR.MINOR.PATCH`

- **MAJOR**: Breaking changes to stable conventions
- **MINOR**: New conventions, non-breaking changes
- **PATCH**: Documentation, bug fixes

### Release Process
1. Tag release: `git tag v1.2.0`
2. Generate changelog
3. Publish to artifact repository
4. Notify teams via Slack

## Quality Standards

### Convention Requirements
- ✅ Valid YAML schema
- ✅ Passes `weaver registry check`
- ✅ Includes brief, examples, stability
- ✅ Documentation updated
- ✅ Tested in at least one service

### Golden Config Requirements
- ✅ Includes all required env vars
- ✅ Memory limits configured
- ✅ Tested in staging environment
- ✅ Documentation includes usage examples

## Approval SLA

- **New conventions**: 2 business days
- **Bug fixes**: 1 business day
- **Documentation**: Auto-approved
- **Emergency changes**: Same day

## Communication Channels

- **Registry issues**: GitHub Issues
- **Quick questions**: #observability Slack
- **Office hours**: Wednesdays 2-3pm MT
- **On-call**: PagerDuty "Platform Engineering"
