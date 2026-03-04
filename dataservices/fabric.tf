# Create Microsoft Fabric Capacity
resource "azurerm_fabric_capacity" "main" {
  count               = var.inputs.fabric_capacity.enable ? 1 : 0
  name                = "msfabric${var.inputs.environment}${var.inputs.location_code}01"
  resource_group_name = local.coreservices_rg_name
  location            = var.inputs.default_location
  sku {
    name = var.inputs.fabric_capacity.sku
    tier = var.inputs.fabric_capacity.tier
  }
  administration_members = var.inputs.fabric_capacity.administration
  tags = merge(var.inputs.fabric_capacity.tags, {
    Purpose = "fabric-capacity"
  })
}



module "data_fabric_nsg" {
  source              = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/networking/terraform-azure-nsg?ref=main"
  for_each            = var.inputs.fabric_nsgs
  nsg_name            = "nsg-data-fabric-${var.inputs.environment}-${var.inputs.location_code}-01"
  location            = var.inputs.default_location
  resource_group_name = local.networking_rg_name
  subnet_id           = local.fabric_subnet_id
  tags                = each.value.tags
  security_rules      = try(each.value.security_rules, {})
}

module "data_fabric_udr" {
  source                  = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/networking/terraform-azure-udr?ref=main"
  for_each                = var.inputs.fabric_udrs
  udr_name                = "rt-data-fabric-${var.inputs.environment}-${var.inputs.location_code}-01"
  udr_location            = var.inputs.default_location
  udr_resource_group_name = local.networking_rg_name
  udr_tags                = each.value.tags
  udr_routes              = try(each.value.routes, {})
  subnet_associations = {
    "fabric-subnet" = {
      subnet_id = local.fabric_subnet_id
    }
  }
}
