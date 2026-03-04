# Create nic for VM
module "data_network_interfaces" {
  count = var.inputs.environment == "pre-prod" ? 1 : 0
  source                  = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/networking/terraform-azure-nic?ref=main"
  nic_name                = "nic-data-vm-${var.inputs.environment}-${var.inputs.location_code}-01"
  nic_location            = var.inputs.default_location
  nic_resource_group_name = local.coreservices_rg_name
  nic_ip_configurations = [
    {
      name                          = "internal"
      subnet_id                     = local.vm_subnet_id
      private_ip_address_allocation = "Dynamic"
      public_ip_address_id          = null
      primary                       = true
    }
  ]
  nic_tags = merge(var.inputs.data_vm.tags, {
    Purpose = "data-vm"
    VM_Type = "Windows"
  })
}

#Create Windows VM
module "data_vms" {
  count = var.inputs.environment == "pre-prod" ? 1 : 0
  source                          = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/compute/terraform-azure-windows-vm?ref=main"
  vm_name                         = var.inputs.data_vm.vm_name
  vm_location                     = var.inputs.default_location
  vm_resource_group_name          = local.coreservices_rg_name
  vm_size                         = var.inputs.data_vm.size
  vm_admin_username               = var.inputs.data_vm.admin_username
  vm_admin_password               = local.vm_password
  vm_computer_name                = var.inputs.data_vm.vm_name
  vm_license_type                 = "Windows_Client"
  vm_network_interface_ids        = [module.data_network_interfaces[0].nic_id]
  vm_os_disk_caching              = var.inputs.data_vm.os_disk.caching
  vm_os_disk_storage_account_type = var.inputs.data_vm.os_disk.storage_account_type
  vm_os_disk_size_gb              = var.inputs.data_vm.os_disk.disk_size_gb
  vm_source_image_publisher       = var.inputs.data_vm.source_image.publisher
  vm_source_image_offer           = var.inputs.data_vm.source_image.offer
  vm_source_image_sku             = var.inputs.data_vm.source_image.sku
  vm_source_image_version         = var.inputs.data_vm.source_image.version
  vm_data_disks                   = var.inputs.data_vm.vm_data_disks
  vm_encryption_at_host_enabled   = var.inputs.data_vm.secure_boot_enabled
  vm_identity_type                = var.inputs.data_vm.vm_identity_type
  vm_enable_aad_login             = true
  vm_tags = merge(var.inputs.data_vm.tags, {
    Purpose = "data"
    VM_Role = "data"
    OS_Type = "Windows"
  })
  depends_on = [module.data_network_interfaces]
}

# Diagnostic settings configuration
module "data_vm_diagnostic_settings" {
  count = var.inputs.environment == "pre-prod" ? 1 : 0
  source                     = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/management/terraform-azure-diagnostics?ref=feature/lifecycle"
  resource_name              = "data-vm"
  resource_id                = module.data_vms[0].vm_id
  log_analytics_workspace_id = local.log_analytics_workspace_id
  metric_categories_override = var.inputs.data_vm.metric_categories
  log_categories_override    = var.inputs.data_vm.log_categories
}
