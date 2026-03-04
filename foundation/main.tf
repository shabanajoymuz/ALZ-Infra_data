# Create Resource Groups
module "resource_groups" {
  source   = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/management/terraform-azure-resourcegroup?ref=main"
  for_each = var.inputs.resource_groups 
  name     = each.value.name
  location = var.inputs.default_location
  tags     = each.value.tags
}

# Create Virtual Network
module "data_vnet" {
  source              = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/networking/terraform-azure-virtualnetwork?ref=main"
  name                = "vnet-data-${var.inputs.environment}-${var.inputs.location_code}-01"
  address_space       = var.inputs.vnet.address_space
  location            = var.inputs.default_location
  resource_group_name = module.resource_groups[var.inputs.vnet.resourcegroupkey].name
  tags                = var.inputs.vnet.tags
  depends_on          = [module.resource_groups]
}

# Create Subnets 
module "data_subnet" {
  source               = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/networking/terraform-azure-subnet?ref=main"
  for_each             = var.inputs.subnets
  name                 = each.value.name
  virtual_network_name = module.data_vnet.name
  resource_group_name  = module.resource_groups[var.inputs.vnet.resourcegroupkey].name
  address_prefix       = each.value.address_prefix
  depends_on           = [module.resource_groups, module.data_vnet]
}

# Create Network Watcher
module "network_watcher" {
  source                              = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/networking/terraform-azure-networkwatcher?ref=main"
  network_watcher_name                = var.inputs.network_watcher.name
  network_watcher_location            = var.inputs.default_location
  network_watcher_resource_group_name = module.resource_groups[var.inputs.network_watcher.resourcegroupkey].name
  network_watcher_tags                = var.inputs.network_watcher.tags
}

