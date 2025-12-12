#!/usr/bin/env bash
set -euo pipefail

echo "🔍 Checking Terraform installation..."
if ! command -v terraform >/dev/null 2>&1; then
  echo "❌ Terraform not found. Install Terraform first."
  exit 1
fi

echo "🔄 Starting Terraform state rename operations..."

terraform state mv azurerm_resource_group.res-0 azurerm_resource_group.AppGW-0
terraform state mv azurerm_application_gateway.res-1 azurerm_application_gateway.AppGW-1
terraform state mv azurerm_public_ip.res-2 azurerm_public_ip.AppGW-2
terraform state mv azurerm_virtual_network.res-3 azurerm_virtual_network.AppGW-3
terraform state mv azurerm_subnet.res-4 azurerm_subnet.AppGW-4

echo "✅ State renaming completed successfully!"
echo "➡️  Next step: run 'terraform plan' to verify everything."
