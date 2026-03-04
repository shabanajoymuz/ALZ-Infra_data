inputs = {
  domain           = "data"           # Content Management System domain
  environment      = "preprod"        # preprodelopment environment
  location_code    = "frc"            # France Central
  instance_number  = 01               # Instance number (becomes 01)
  default_location = "france central" # Default location for all resources
  resource_prefix  = "data"

  # Management and Connectivity Subscriptions
  mgmt_subscription_id       = "655d4e2e-f3f2-466d-b5ab-b73216d93fb2"
  conn_subscription_id       = "87493626-db83-4ae1-95f9-6c41354ce8c7"
  foundation_subscription_id = "2794f7d5-dc32-4a70-b7ca-b915e2b74781"
  data_prod_subscription_id     = "977b6be7-f489-42ce-8aeb-39ddaf1ddf58"
  data_preprd_subscription_id = "2794f7d5-dc32-4a70-b7ca-b915e2b74781"

  # Foundation Layer References
  data_vnet_name = "vnet-data-preprod-frc-01"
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
      name = "rg-data-net-preprod-frc-01"
    }
    coreservices = {
      name = "rg-data-core-preprod-frc-01"
    }
  }

  data_subnet = {
    "pe-subnet" = {
      name = "snet-data-pe-preprod-frc-01"
    }
    "vm-subnet" = {
      name = "snet-data-vm-preprod-frc-01"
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
    is_shared_access_key_enabled  = false
    is_manual_connection          = false
    log_categories                = []
    metric_categories             = ["Transaction"]
    tags = {
      cloud-platform = "Azure"
      app-name       = "data"
      host-group     = "preprod"
      environment    = "preprod"
      owner          = "data"
      service-type   = "az-datalake"
      Role           = "data lake"
    }
  }

  #Fabric Capacity Configuration
  fabric_capacity = {
    enable         = true
    sku            = "F32"
    tier           = "Fabric"
    administration = ["joshua.mcdonald@2GTHR.onmicrosoft.com"]
    tags = {
      cloud-platform = "Azure"
      app-name       = "data"
      host-group     = "preprod"
      environment    = "preprod"
      owner          = "data"
      service-type   = "az-fabric"
      Role           = "fabric"
    }
  }

  #NSG Rules
  nsgs = {
    "data-nsg" = {
      tags = {
        cloud-platform = "Azure"
        app-name       = "data"
        host-group     = "preprod"
        environment    = "preprod"
        owner          = "data"
        CostCenter     = "Not_Defined"
        Project        = "Not_Defined"
        service-type   = "NSG"
        Role           = "network security groups"
      }
      security_rules = {
        "Allow-HTTPS-Outbound" = {
          direction                  = "Outbound"
          access                     = "Allow"
          priority                   = 110
          protocol                   = "Tcp"
          source_port_range          = "*"
          destination_port_range     = "443"
          source_address_prefix      = "10.4.0.64/26"
          destination_address_prefix = "internet"
        }
        "Allow-HTTP-Outbound" = {
          priority                   = 120
          direction                  = "Outbound"
          access                     = "Allow"
          protocol                   = "Tcp"
          source_port_range          = "*"
          destination_port_range     = "80"
          source_address_prefix      = "10.4.0.64/26"
          destination_address_prefix = "Internet"
        }
        "Allow-RDP-Inbound" = {
          direction                  = "Inbound"
          access                     = "Allow"
          priority                   = 130
          protocol                   = "Tcp"
          destination_port_range     = "3389"
          source_port_range          = "*"
          source_address_prefix      = "10.0.1.0/26"
          destination_address_prefix = "10.4.0.64/26"
        }
        "Allow-SSH-Outbound" = {
          direction                  = "Outbound"
          access                     = "Allow"
          priority                   = 140
          protocol                   = "Tcp"
          source_port_range          = "*"
          destination_port_range     = "22"
          source_address_prefix      = "VirtualNetwork"
          destination_address_prefix = "Storage.FranceCentral"
        }
        "Allow-SSH-Inbound" = {
          direction                  = "Inbound"
          access                     = "Allow"
          priority                   = 150
          protocol                   = "Tcp"
          source_port_range          = "*"
          destination_port_range     = "22"
          source_address_prefix      = "VirtualNetwork"
          destination_address_prefix = "Storage.FranceCentral"
        }
    } }
  }

  #User Defined Route Tables
  udrs = {
    "data-udr" = {
      tags = {
        cloud-platform = "Azure"
        app-name       = "data"
        host-group     = "preprod"
        environment    = "preprod"
        owner          = "data"
        CostCenter     = "Not_Defined"
        Project        = "Not_Defined"
        service-type   = "az-route-table"
        Role           = "route table"
      }
      routes = {
        "Default-Route" = {
          address_prefix         = "0.0.0.0/0"
          next_hop_type          = "VirtualAppliance"
          next_hop_in_ip_address = "10.0.0.4"
        }
      }
    }
  }

  #Windows VM configurations
  data_vm = {
    vm_name             = "vmdatapreprod01"
    size                = "Standard_B8ls_v2"
    admin_username      = "datanonprodvmadmin"
    secure_boot_enabled = true
    vm_identity_type    = "SystemAssigned"
    tags = {
      cloud-platform = "Azure"
      app-name       = "data"
      host-group     = "preprod"
      environment    = "preprod"
      owner          = "data"
      CostCenter     = "Not_Defined"
      Project        = "Not_Defined"
      service-type   = "az-vm"
      Role           = "virtual machine"
    }
    # OS Disk Configuration
    os_disk = {
      caching              = "ReadWrite"
      storage_account_type = "StandardSSD_LRS"
      disk_size_gb         = 127
    }
    # OS Image Configuration
    source_image = {
      publisher = "MicrosoftWindowsDesktop"
      offer     = "windows-11"
      sku       = "win11-24h2-pro"
      version   = "latest"
    }
    # Data Disk Configuration
    vm_data_disks = [
      {
        name                 = "vmdatapreprod01-datadisk"
        size_gb              = 8
        storage_account_type = "StandardSSD_LRS"
        create_option        = "Empty"
        source_resource_id   = null
        encryption_set_id    = null
        lun                  = 0
        caching              = "ReadWrite"
      }
    ]
    metric_categories = ["AllMetrics"]
    log_categories    = []

  }

#Keyvault configuration
  keyvault = {
    key_vault_name                           = "kv-data-preprod-frc-02"
    key_vault_enabled_for_disk_encryption   = true
    key_vault_enabled_for_deployment        = true
    key_vault_enabled_for_template_deployment = true
    key_vault_soft_delete_retention_days    = 90
    key_vault_purge_protection_enabled      = true
    sku                                      = "standard"
    key_vault_public_network_access_enabled = false
    #key_vault_enable_rbac_authorization     = true 
    log_categories    = ["AuditEvent"]
    metric_categories = ["AllMetrics"]
    tags = {
      cloud-platform = "Azure"
      app-name       = "data"
      host-group     = "preprod"
      environment    = "preprod"
      owner          = "data"
      CostCenter     = "Not_Defined"
      Project        = "Not_Defined"
      service-type   = "az-keyvault"
      Role           = "keyvault"
    }
    
  }
}
