#!/bin/bash
set -euo pipefail

# Self-Service Receiver Template Generator
# Usage: ./scripts/generate-receiver-template.sh <receiver-name>

RECEIVER_NAME="${1:-}"

if [ -z "$RECEIVER_NAME" ]; then
    echo "Usage: $0 <receiver-name>"
    echo "Example: $0 snowflake"
    exit 1
fi

RECEIVER_DIR="registry/${RECEIVER_NAME}"

if [ -d "$RECEIVER_DIR" ]; then
    echo "Error: Receiver '${RECEIVER_NAME}' already exists"
    exit 1
fi

echo "Creating template for receiver: ${RECEIVER_NAME}"

mkdir -p "$RECEIVER_DIR"

cat > "${RECEIVER_DIR}/metrics.yaml" <<TEMPLATE
groups:
  - id: ${RECEIVER_NAME}.attributes
    type: attribute_group
    stability: alpha
    brief: "${RECEIVER_NAME} receiver attributes"
    attributes:
      - id: resource.id
        type: string
        stability: alpha
        brief: "Resource identifier"
        examples: ["resource-123"]

  - id: ${RECEIVER_NAME}.example.metric
    metric_name: ${RECEIVER_NAME}.example.metric
    type: metric
    stability: alpha
    brief: "Example metric for ${RECEIVER_NAME}"
    unit: "{unit}"
    instrument: gauge
    attributes:
      - ref: resource.id
TEMPLATE

echo "✅ Template created at: ${RECEIVER_DIR}/metrics.yaml"
echo ""
echo "Next steps:"
echo "1. Edit ${RECEIVER_DIR}/metrics.yaml with your metrics"
echo "2. Add to registry/registry_manifest.yaml:"
echo "   - ${RECEIVER_NAME}/metrics.yaml"
echo "3. Validate: weaver registry check -r registry"
echo "4. Generate code: weaver registry generate --registry=registry --templates=templates/registry/codegen ${RECEIVER_NAME}"
