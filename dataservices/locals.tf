# locals {
#   networking_rg_name         = data.azurerm_resource_group.groups["networking"].name
#   coreservices_rg_name       = data.azurerm_resource_group.groups["coreservices"].name
#   vnet_id                    = data.azurerm_virtual_network.data_vnet.id
#   pe_subnet_id               = data.azurerm_subnet.data_subnet["pe-subnet"].id
#   vm_subnet_id               = data.azurerm_subnet.data_subnet["vm-subnet"].id
#   fabric_subnet_id           = data.azurerm_subnet.data_subnet["fabric-subnet"].id
#   log_analytics_workspace_id = data.azurerm_log_analytics_workspace.log_analytics_workspace.id
#   storage_dns_zone           = data.azurerm_private_dns_zone.data_dns_zones["blob"].id
#   data_lake_dns_zone         = data.azurerm_private_dns_zone.data_dns_zones["dfs"].id
#   vm_password                = data.azurerm_key_vault_secret.datavmpwd.value
#   jumphost_password          = data.azurerm_key_vault_secret.datajumphostpwd.value
# }

locals {
  create_vm = var.inputs.environment == "preprod"

  networking_rg_name         = data.azurerm_resource_group.groups["networking"].name
  coreservices_rg_name       = data.azurerm_resource_group.groups["coreservices"].name
  vnet_id                    = data.azurerm_virtual_network.data_vnet.id
  pe_subnet_id               = data.azurerm_subnet.data_subnet["pe-subnet"].id
  fabric_subnet_id           = data.azurerm_subnet.data_subnet["fabric-subnet"].id
  log_analytics_workspace_id = data.azurerm_log_analytics_workspace.log_analytics_workspace.id
  storage_dns_zone           = data.azurerm_private_dns_zone.data_dns_zones["blob"].id
  data_lake_dns_zone         = data.azurerm_private_dns_zone.data_dns_zones["dfs"].id

  #  VM related locals (ONLY evaluated in preprod)
  vm_subnet_id      = local.create_vm ? data.azurerm_subnet.data_subnet["vm-subnet"].id : null
  vm_password       = local.create_vm ? data.azurerm_key_vault_secret.datavmpwd.value : null
  jumphost_password = local.create_vm ? data.azurerm_key_vault_secret.datajumphostpwd.value : null
}
