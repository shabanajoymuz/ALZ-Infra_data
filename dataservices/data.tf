data "azurerm_client_config" "current" {}

data "azurerm_resource_group" "groups" {
  for_each = var.inputs.resource_groups
  name     = each.value.name
  provider = azurerm.foundation   # optionally if needed
}

data "azurerm_virtual_network" "data_vnet" {
  name                = var.inputs.data_vnet_name
  resource_group_name = data.azurerm_resource_group.groups["networking"].name
  provider            = azurerm.foundation
}

data "azurerm_subnet" "data_subnet" {
  for_each             = var.inputs.data_subnet
  name                 = each.value.name
  resource_group_name  = data.azurerm_resource_group.groups["networking"].name
  virtual_network_name = data.azurerm_virtual_network.data_vnet.name
  provider             = azurerm.foundation
}

data "azurerm_log_analytics_workspace" "log_analytics_workspace" {
  name                = var.inputs.log_analytics_workspace_name
  resource_group_name = var.inputs.log_analytics_workspace_resource_group_name
  provider            = azurerm.mgmt
}


data "azurerm_private_dns_zone" "data_dns_zones" {
  for_each = var.inputs.private_dns_zones
  provider = azurerm.conn
  name                = each.value.name
  resource_group_name = var.inputs.dns_zone_rg
}

data "azurerm_private_dns_zone" "kv_zone" {
  provider            = azurerm.conn
  name                = "privatelink.vaultcore.azure.net"    
  resource_group_name = var.inputs.dns_zone_rg 
}

# Fetch VM password from Key Vault
data "azurerm_key_vault" "mgmt_kv" {
  name                = var.inputs.key_vault_name
  resource_group_name = var.inputs.key_vault_rg
  provider            = azurerm.mgmt
}

data "azurerm_key_vault_secret" "datavmpwd" {
  name         = "data-nonprod-vmadmin" 
  key_vault_id = data.azurerm_key_vault.mgmt_kv.id
  provider            = azurerm.mgmt
}

data "azurerm_key_vault_secret" "datajumphostpwd" {
  name         = "vmjbxdtpreprd01-admin-password" 
  key_vault_id = data.azurerm_key_vault.mgmt_kv.id
  provider            = azurerm.mgmt
}
