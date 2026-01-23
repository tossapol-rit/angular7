#!/bin/bash

# Vault Initialization Script
# This script initializes secrets in HashiCorp Vault for angular7

VAULT_ADDR="http://localhost:8200"
VAULT_TOKEN=""
PROJECT_NAME="angular7"
SECRET_PATH="secret/apps/${PROJECT_NAME}"
SECRET_API_PATH="secret/data/apps/${PROJECT_NAME}"

echo "🔐 Initializing Vault secrets for ${PROJECT_NAME}..."
echo ""

# Check if Vault is accessible
if ! curl -s -f -H "X-Vault-Token: ${VAULT_TOKEN}" "${VAULT_ADDR}/v1/sys/health" > /dev/null 2>&1; then
  echo "❌ Error: Cannot connect to Vault at ${VAULT_ADDR}"
  echo "Please ensure Vault is running and the token is valid."
  echo ""
  echo "For local Vault:"
  echo "  ./vault-start.sh"
  exit 1
fi

echo "✓ Connected to Vault"

echo "⚠️  No initial secrets provided"
echo "You can add secrets later using:"
echo "  vault kv put ${SECRET_PATH} key=value"

echo ""
echo "✅ Vault initialization complete!"
echo ""
echo "To view secrets:"
echo "  export VAULT_ADDR=${VAULT_ADDR}"
echo "  export VAULT_TOKEN=${VAULT_TOKEN}"
echo "  vault kv get ${SECRET_PATH}"
