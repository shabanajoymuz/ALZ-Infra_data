inputs = {
  domain           = "data"           # Content Management System domain
  environment      = "prod"           # prodelopment environment
  location_code    = "frc"            # France Central
  number           = 01               # Instance number (becomes 01)
  default_location = "france central" # Default location for all resources

  resource_groups = {
    networking = {
      name = "rg-data-net-prod-frc-01"
      tags = {
        cloud-platform = "Azure"
        app-name       = "data"
        host-group     = "prod"
        environment    = "prod"
        owner          = "data"
        service-type   = "az-rg"
        Role           = "resource group"
      }
    },
    coreservices = {
      name = "rg-data-core-prod-frc-01"
      tags = {
        cloud-platform = "Azure"
        app-name       = "data"
        host-group     = "prod"
        environment    = "prod"
        owner          = "data"
        service-type   = "az-rg"
        Role           = "resource group"
      }
    }
  }

  vnet = {
    address_space    = ["10.4.1.0/24"]
    resourcegroupkey = "networking"
    tags = {
      cloud-platform = "Azure"
      app-name       = "data"
      host-group     = "prod"
      environment    = "prod"
      owner          = "data"
      CostCenter     = "Not_Defined"
      Project        = "Not_Defined"
      service-type   = "az-rg"
      Role           = "virtual network"
    }
  }

  subnets = {
    pe-subnet = {
      name             = "snet-data-pe-prod-frc-01"
      address_prefix   = "10.4.1.0/26"
      resourcegroupkey = "networking"
    }
    fabric-subnet = {
      name             = "snet-data-fabric-prod-frc-01"
      address_prefix   = "10.4.1.64/28"
      resourcegroupkey = "networking"
      subnet_delegation = {
        name = "fabric-capacity-delegation"
        service_delegation = {
          name    = "Microsoft.PowerPlatform/vnetaccesslinks"
          actions = ["Microsoft.Network/virtualNetworks/subnets/join/action"]
        }
      }
    }
  }

  network_watcher = {
    name             = "network-watcher-data-prod-frc-01"
    resourcegroupkey = "networking"
    tags = {
      cloud-platform = "Azure"
      app-name       = "data"
      host-group     = "prod"
      environment    = "prod"
      owner          = "data"
      service-type   = "az-rg"
      Role           = "network watcher"
    }
  }
}

