
# Data Lake Storage Outputs
output "data_lake_storage" {
  description = "Data Lake storage account information"
  value = {
    name                = module.data_lake_storage.storage_account_name
    id                  = module.data_lake_storage.storage_account_id
    resource_group_name = module.data_lake_storage.storage_account_resource_group_name
  }
}

# Data Lake Storage Outputs for SFTP 
output "data_lake_sftp" {
  description = "Data Lake storage account information"
  value = {
    name                = module.data_lake_sftp.storage_account_name
    id                  = module.data_lake_sftp.storage_account_id
    resource_group_name = module.data_lake_sftp.storage_account_resource_group_name
  }
}



output "data_lake_private_endpoint" {
  description = "Datalake private endpoint details"
  value       = try(module.data_lake_private_endpoint.data_lake_private_endpoint, {})
}

# Fabric Capacity Output
output "fabric_capacity" {
  description = "Microsoft Fabric capacity information"
  value = {
    name = var.inputs.fabric_capacity.enable ? azurerm_fabric_capacity.main[0].name : null
    id =var.inputs.fabric_capacity.enable ? azurerm_fabric_capacity.main[0].id : null
  }

}

output "windows_vm" {
  value = var.inputs.environment == "preprod" ? {
    id               = module.data_vms[0].vm_id
    name             = module.data_vms[0].vm_name
    vm_computer_name = module.data_vms[0].vm_computer_name
  } : null
}

output "fabric_nsg_names" {
  description = "Names of all created NSGs"
  value = {
    for key, mod in module.data_fabric_nsg : key => mod.nsg_name
  }
}

output "fabric_nsg_ids" {
  description = "IDs of all created Network Security Groups"
  value = {
    for key, mod in module.data_fabric_nsg : key => mod.nsg_id
  }
}

output "pe_nsg_names" {
  description = "Names of all created NSGs"
  value = {
    for key, mod in module.data_pe_nsg : key => mod.nsg_name
  }
}

output "pe_nsg_ids" {
  description = "IDs of all created Network Security Groups"
  value = {
    for key, mod in module.data_pe_nsg : key => mod.nsg_id
  }
}

output "key_vault_id" {
  description = "The ID of the Key Vault"
  value       = module.keyvault.key_vault_id
}

output "key_vault_name" {
  description = "The name of the Key Vault"
  value       = module.keyvault.key_vault_name
}





