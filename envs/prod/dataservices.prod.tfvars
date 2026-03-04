inputs = {
  domain           = "data"           # Content Management System domain
  environment      = "prod"           # prodelopment environment
  location_code    = "frc"            # France Central
  instance_number  = 01               # Instance number (becomes 01)
  default_location = "france central" # Default location for all resources
  resource_prefix  = "data"

  # Management and Connectivity Subscriptions
  mgmt_subscription_id        = "655d4e2e-f3f2-466d-b5ab-b73216d93fb2"
  conn_subscription_id        = "87493626-db83-4ae1-95f9-6c41354ce8c7"
  foundation_subscription_id  = "977b6be7-f489-42ce-8aeb-39ddaf1ddf58"
  data_prod_subscription_id   = "977b6be7-f489-42ce-8aeb-39ddaf1ddf58"
  data_preprd_subscription_id = "2794f7d5-dc32-4a70-b7ca-b915e2b74781"

  # Foundation Layer References
  data_vnet_name = "vnet-data-prod-frc-01"
  dns_zone_rg    = "rg-conn-hub-dns-frc-01"

  # Log Analytics Workspace
  log_analytics_workspace_name                = "law-mgmt-frc-01"
  log_analytics_workspace_resource_group_name = "rg-mgmt-core-frc-01"

  # Key vault reference for VM passwords
  key_vault_name = "kv-mgmt-core-frc-01"
  key_vault_rg   = "rg-mgmt-core-frc-01"

  # Foundation Layer References
  resource_groups = {
    networking = {
      name = "rg-data-net-prod-frc-01"
    }
    coreservices = {
      name = "rg-data-core-prod-frc-01"
    }
  }

  data_subnet = {
    "pe-subnet" = {
      name = "snet-data-pe-prod-frc-01"
    }
    "fabric-subnet" = {
      name = "snet-data-fabric-prod-frc-01"
    }
  }

  private_dns_zones = {
    blob = {
      name = "privatelink.blob.core.windows.net"
    }
    dfs = {
      name = "privatelink.dfs.core.windows.net"
    }
  }

  # Data Lake Configuration
  data_lake = {
    account_tier                  = "Standard"
    account_replication_type      = "LRS"
    account_kind                  = "StorageV2"
    access_tier                   = "Hot"
    is_hns_enabled                = true
    public_network_access_enabled = false
    is_shared_access_key_enabled  = true
    is_manual_connection          = false
    log_categories                = []
    metric_categories             = ["Transaction"]
    tags = {
      cloud-platform = "Azure"
      app-name       = "data"
      host-group     = "prod"
      environment    = "prod"
      owner          = "data"
      service-type   = "az-datalake"
      Role           = "data lake"
    }
  }
  storage_container = {
    "bronze-pps" = {
      container_access_type = "private"
      metadata = {
        team = "data"
      }
    }
  }
  #Fabric Capacity Configuration
  fabric_capacity = {
    enable         = true
    sku            = "F16"
    tier           = "Fabric"
    administration = ["joshua.mcdonald@2GTHR.onmicrosoft.com","a.subbian@2GTHR.onmicrosoft.com"]
    tags = {
      cloud-platform = "Azure"
      app-name       = "data"
      host-group     = "prod"
      environment    = "prod"
      owner          = "data"
      service-type   = "az-fabric"
      Role           = "fabric"
    }
  }

  #NSG Rules for Fabric capapcity
  fabric_nsgs = {
    "fabric-nsg" = {
      tags = {
        cloud-platform = "Azure"
        app-name       = "data"
        host-group     = "prod"
        environment    = "prod"
        owner          = "data"
        CostCenter     = "Not_Defined"
        Project        = "Not_Defined"
        service-type   = "NSG"
        Role           = "network security groups"
      }
    }
  }

  #User Defined Route Tables for Fabric capacity
  fabric_udrs = {
    "fabric_udr" = {
      tags = {
        cloud-platform = "Azure"
        app-name       = "data"
        host-group     = "prod"
        environment    = "prod"
        owner          = "data"
        CostCenter     = "Not_Defined"
        Project        = "Not_Defined"
        service-type   = "az-route-table"
        Role           = "route table"
      }
      routes = {
        "Fabric-Mi-Cosmos-Db" = {
          address_prefix         = "192.168.32.0/27"
          next_hop_type          = "VirtualAppliance"
          next_hop_in_ip_address = "10.0.0.4"
        }
      }
    }
  }

  #NSG Rules for Datalake
  pe_nsgs = {
    "pe-nsg" = {
      tags = {
        cloud-platform = "Azure"
        app-name       = "data"
        host-group     = "prod"
        environment    = "prod"
        owner          = "data"
        CostCenter     = "Not_Defined"
        Project        = "Not_Defined"
        service-type   = "NSG"
        Role           = "network security groups"
      }
    }
  }

  #User Defined Route Tables for Fabric capacity
  pe_udrs = {
    "pe-udr" = {
      tags = {
        cloud-platform = "Azure"
        app-name       = "data"
        host-group     = "prod"
        environment    = "prod"
        owner          = "data"
        CostCenter     = "Not_Defined"
        Project        = "Not_Defined"
        service-type   = "az-route-table"
        Role           = "route table"
      }
      routes = {
        "route-to-internet" = {
          address_prefix         = "0.0.0.0/0"
          next_hop_type          = "VirtualAppliance"
          next_hop_in_ip_address = "10.0.0.4"
        }
      }
    }
  }


  #Keyvault configuration

  keyvault = {
    key_vault_name                            = "kv-data-prod-frc-01"
    key_vault_enabled_for_disk_encryption     = true
    key_vault_enabled_for_deployment          = true
    key_vault_enabled_for_template_deployment = true
    key_vault_soft_delete_retention_days      = 90
    key_vault_purge_protection_enabled        = true
    sku                                       = "standard"
    key_vault_public_network_access_enabled   = false
    key_vault_enable_rbac_authorization       = true
    log_categories                            = ["AuditEvent"]
    metric_categories                         = ["AllMetrics"]
    tags = {
      cloud-platform = "Azure"
      app-name       = "data"
      host-group     = "prod"
      environment    = "prod"
      owner          = "data"
      CostCenter     = "Not_Defined"
      Project        = "Not_Defined"
      service-type   = "az-keyvault"
      Role           = "keyvault"
    }

  }


  #Windows VM configurations
  data_vm = {
    vm_name             = ""
    size                = ""
    admin_username      = ""
    secure_boot_enabled = false
    vm_identity_type    = ""
    tags                = {}
    os_disk = {
      caching              = ""
      storage_account_type = ""
      disk_size_gb         = 0
    }
    source_image      = {}
    vm_data_disks     = []
    metric_categories = []
    log_categories    = []
  }
}
