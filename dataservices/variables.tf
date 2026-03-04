# Data Services Layer Variables

variable "inputs" {
  description = "Input values for DNS zone links"
  type = object({
    default_location                            = string
    resource_prefix                             = string
    environment                                 = string
    location_code                               = string
    instance_number                             = string
    data_vnet_name                              = string
    log_analytics_workspace_name                = string
    log_analytics_workspace_resource_group_name = string
    dns_zone_rg                                 = string
    mgmt_subscription_id                        = string
    conn_subscription_id                        = string
    foundation_subscription_id                  = string
    data_prod_subscription_id                   = string
    data_preprd_subscription_id                 = string
    key_vault_name                              = string
    key_vault_rg                                = string

    # ---------- Foundation references ----------
    resource_groups = map(object({
      name = string

    }))

    data_subnet = map(object({
      name = string
    }))

    private_dns_zones = map(object({
      name = string
    }))

    # ---------- Dat Lake Config ----------
    data_lake = object({
      account_tier                  = string
      access_tier                   = string
      account_replication_type      = string
      account_kind                  = string
      public_network_access_enabled = bool
      is_hns_enabled                = bool
      is_shared_access_key_enabled  = bool
      metric_categories             = list(string)
      log_categories                = list(string)
      is_manual_connection          = bool
      tags                          = map(string)
    })

    storage_container = map(object({
      container_access_type = optional(string, "private")
      metadata              = optional(map(string))
    }))

    # ---------- Fabric Capacity Config ----------
    fabric_capacity = object({
      enable         = bool
      sku            = string
      tier           = string
      administration = list(string)
      tags           = map(string)
    })

    # ---------- NSG Rules for Fabric Capacity----------
    fabric_nsgs = optional(map(object({
      security_rules = optional(map(object({
        priority                   = number
        direction                  = string
        access                     = string
        protocol                   = string
        source_port_range          = string
        destination_port_range     = string
        source_address_prefix      = string
        destination_address_prefix = string
      })), {})
      tags = map(string)
    })), {})


    # ---------- Routes Tables for Fabric Capacity ----------
    fabric_udrs = map(object({
      routes = optional(map(object({
        address_prefix         = string
        next_hop_type          = string
        next_hop_in_ip_address = optional(string)
      })))
      tags = map(string)
    }))

    # ---------- NSG Rules for Datalake----------
    pe_nsgs = optional(map(object({
      security_rules = optional(map(object({
        priority                   = number
        direction                  = string
        access                     = string
        protocol                   = string
        source_port_range          = string
        destination_port_range     = string
        source_address_prefix      = string
        destination_address_prefix = string
      })), {})
      tags = map(string)
    })), {})

    # ---------- Routes Tables for Datalake----------
    pe_udrs = map(object({
      routes = optional(map(object({
        address_prefix         = string
        next_hop_type          = string
        next_hop_in_ip_address = optional(string)
      })))
      tags = map(string)
    }))

    # ---------- Wndows Virtual Machine Config ----------
    data_vm = optional(object({
      vm_name             = string
      size                = string
      admin_username      = string
      secure_boot_enabled = bool
      vm_identity_type    = string
      tags                = map(string)
      os_disk = object({
        caching              = string
        storage_account_type = string
        disk_size_gb         = number
      })
      source_image = object({
        publisher = optional(string)
        offer     = optional(string)
        sku       = optional(string)
        version   = optional(string)
      })
      vm_data_disks = optional(list(object({
        name                 = string
        size_gb              = number
        storage_account_type = string
        create_option        = string
        source_resource_id   = string
        encryption_set_id    = string
        lun                  = number
        caching              = string
      })))
      metric_categories = list(string)
      log_categories    = list(string)
    }))


    keyvault = object({
      key_vault_name                            = string
      key_vault_enabled_for_disk_encryption     = bool
      key_vault_enabled_for_deployment          = bool
      key_vault_enabled_for_template_deployment = bool
      key_vault_soft_delete_retention_days      = number
      key_vault_purge_protection_enabled        = bool
      sku                                       = string
      key_vault_public_network_access_enabled   = bool
      key_vault_enable_rbac_authorization       = bool
      metric_categories                         = list(string)
      log_categories                            = list(string)
      tags                                      = map(string)
    })

  })
}

