
# Create Storage Account for Data Lake Gen2
module "data_lake_storage" {
  source                                        = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/storage/terraform-azure-storageaccount?ref=main"
  storage_account_resource_group_name           = local.coreservices_rg_name
  storage_account_name                          = "stdl${var.inputs.environment}${var.inputs.location_code}01"
  storage_account_location                      = var.inputs.default_location
  storage_account_tier                          = var.inputs.data_lake.account_tier
  storage_account_replication_type              = var.inputs.data_lake.account_replication_type
  storage_account_kind                          = var.inputs.data_lake.account_kind
  storage_account_access_tier                   = var.inputs.data_lake.access_tier
  storage_account_is_hns_enabled                = var.inputs.data_lake.is_hns_enabled
  storage_account_is_sftp_enabled               = false
  storage_account_shared_access_key_enabled     = var.inputs.data_lake.is_shared_access_key_enabled
  storage_account_public_network_access_enabled = var.inputs.data_lake.public_network_access_enabled
  storage_account_tags                          = var.inputs.data_lake.tags
}

# Create Private Endpoint for Data Lake Storage Account
module "data_lake_private_endpoint" {
  source                               = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/networking/terraform-azure-privateendpoint?ref=main"
  private_endpoint_name                = "pe-datalake-${module.data_lake_storage.storage_account_name}"
  private_endpoint_location            = var.inputs.default_location
  private_endpoint_resource_group_name = local.networking_rg_name
  private_endpoint_subnet_id           = local.pe_subnet_id
  private_service_connection_name      = "psc-${module.data_lake_storage.storage_account_name}"
  private_connection_resource_id       = module.data_lake_storage.storage_account_id
  subresource_names                    = ["dfs"]
  is_manual_connection                 = var.inputs.data_lake.is_manual_connection

  private_dns_zone_group = {
    name                 = lower("dns-${var.inputs.resource_prefix}-${var.inputs.environment}-${var.inputs.location_code}-${var.inputs.instance_number}")
    private_dns_zone_ids = [local.data_lake_dns_zone]
  }

  private_endpoint_tags = merge(var.inputs.data_lake.tags, {
    Purpose = "data-lake-pe"
  })
}

# Create Diagnostic Settings for Data Lake Storage (using management Log Analytics)
module "data_lake_diagnostic_settings" {
  source                     = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/management/terraform-azure-diagnostics?ref=main"
  resource_name              = "data-lake-diagnostics"
  resource_id                = module.data_lake_storage.storage_account_id
  log_analytics_workspace_id = local.log_analytics_workspace_id
  metric_categories_override = var.inputs.data_lake.metric_categories
  log_categories_override    = var.inputs.data_lake.log_categories
}

resource "azurerm_storage_container" "storage_container" {
  for_each = var.inputs.storage_container
  name                  = "${var.inputs.environment}-bronze-pps"
  storage_account_id      = module.data_lake_storage.storage_account_id 
  container_access_type = each.value.container_access_type
  metadata              = each.value.metadata
}



module "data_lake_sftp" {
  source                                        = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/storage/terraform-azure-storageaccount?ref=main"
  storage_account_resource_group_name           = local.coreservices_rg_name
  storage_account_name                          = "stdl${var.inputs.environment}${var.inputs.location_code}02"
  storage_account_location                      = var.inputs.default_location
  storage_account_tier                          = var.inputs.data_lake.account_tier
  storage_account_replication_type              = var.inputs.data_lake.account_replication_type
  storage_account_kind                          = var.inputs.data_lake.account_kind
  storage_account_access_tier                   = var.inputs.data_lake.access_tier
  storage_account_is_hns_enabled                = var.inputs.data_lake.is_hns_enabled
  storage_account_is_sftp_enabled               = true
  storage_account_public_network_access_enabled = var.inputs.data_lake.public_network_access_enabled
  storage_account_tags                          = var.inputs.data_lake.tags
}

# Create Private Endpoint for Data Lake Storage Account
module "data_lake_sftp_private_endpoint" {
  source                               = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/networking/terraform-azure-privateendpoint?ref=main"
  private_endpoint_name                = "pe-datalake-${module.data_lake_sftp.storage_account_name}"
  private_endpoint_location            = var.inputs.default_location
  private_endpoint_resource_group_name = local.networking_rg_name
  private_endpoint_subnet_id           = local.pe_subnet_id
  private_service_connection_name      = "psc-${module.data_lake_sftp.storage_account_name}"
  private_connection_resource_id       = module.data_lake_sftp.storage_account_id
  subresource_names                    = ["blob"]
  is_manual_connection                 = var.inputs.data_lake.is_manual_connection

  private_dns_zone_group = {
    name                 = lower("dns-${var.inputs.resource_prefix}-${var.inputs.environment}-${var.inputs.location_code}-${var.inputs.instance_number}")
    private_dns_zone_ids = [local.storage_dns_zone]
  }

  private_endpoint_tags = merge(var.inputs.data_lake.tags, {
    Purpose = "data-lake-sftp-pe"
  })
}

# Create Private Endpoint for Data Lake Storage Account
module "data_lake_sftp_dfs_private_endpoint" {
  source                               = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/networking/terraform-azure-privateendpoint?ref=main"
  private_endpoint_name                = "pe-dfs-datalake-${module.data_lake_sftp.storage_account_name}"
  private_endpoint_location            = var.inputs.default_location
  private_endpoint_resource_group_name = local.networking_rg_name
  private_endpoint_subnet_id           = local.pe_subnet_id
  private_service_connection_name      = "psc-dfs-${module.data_lake_sftp.storage_account_name}"
  private_connection_resource_id       = module.data_lake_sftp.storage_account_id
  subresource_names                    = ["dfs"]
  is_manual_connection                 = var.inputs.data_lake.is_manual_connection

  private_dns_zone_group = {
    name                 = lower("dns-dfs-${var.inputs.resource_prefix}-${var.inputs.environment}-${var.inputs.location_code}-${var.inputs.instance_number}")
    private_dns_zone_ids = [local.data_lake_dns_zone]
  }

  private_endpoint_tags = merge(var.inputs.data_lake.tags, {
    Purpose = "data-lake-sftp-pe"
  })
}
# Create Diagnostic Settings for Data Lake Storage (using management Log Analytics)
module "data_lake_sftp_diagnostic_settings" {
  source                     = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/management/terraform-azure-diagnostics?ref=main"
  resource_name              = "data-lake-diagnostics"
  resource_id                = module.data_lake_sftp.storage_account_id
  log_analytics_workspace_id = local.log_analytics_workspace_id
  metric_categories_override = var.inputs.data_lake.metric_categories
  log_categories_override    = var.inputs.data_lake.log_categories
}

module "data_pe_nsg" {
  source              = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/networking/terraform-azure-nsg?ref=main"
  for_each            = var.inputs.pe_nsgs
  nsg_name            = "nsg-data-pe-${var.inputs.environment}-${var.inputs.location_code}-01"
  location            = var.inputs.default_location
  resource_group_name = local.networking_rg_name
  subnet_id           = local.pe_subnet_id
  tags                = each.value.tags
  security_rules      = try(each.value.security_rules, {})
}

module "data_pe_udr" {
  source                  = "git::ssh://git@ssh.dev.azure.com/v3/2GTHR/ALZ-Infra/terraform-modules//modules/networking/terraform-azure-udr?ref=main"
  for_each                = var.inputs.pe_udrs
  udr_name                = "rt-data-pe-${var.inputs.environment}-${var.inputs.location_code}-01"
  udr_location            = var.inputs.default_location
  udr_resource_group_name = local.networking_rg_name
  udr_tags                = each.value.tags
  udr_routes              = try(each.value.routes, {})
  subnet_associations = {
    "pe-subnet" = {
      subnet_id = local.pe_subnet_id
    }
  }
}







