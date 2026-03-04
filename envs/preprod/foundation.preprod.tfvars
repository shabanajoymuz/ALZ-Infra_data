inputs = {
  domain           = "data"           # Content Management System domain
  environment      = "preprod"            # preprodelopment environment
  location_code    = "frc"            # France Central
  number           = 01               # Instance number (becomes 01)
  default_location = "france central" # Default location for all resources

  resource_groups = {
    networking = {
      name = "rg-data-net-preprod-frc-01"
      tags = {
      cloud-platform = "Azure"
      app-name       = "data"
      host-group     = "preprod"
      environment    = "preprod"
      owner          = "data"
      service-type   = "az-rg"
      Role           = "resource group"
      }
    },
    coreservices = {
      name = "rg-data-core-preprod-frc-01"
      tags = {
      cloud-platform = "Azure"
      app-name       = "data"
      host-group     = "preprod"
      environment    = "preprod"
      owner          = "data"
      service-type   = "az-rg"
      Role           = "resource group"
      }
    }
  }

  vnet = {
    address_space    = ["10.4.0.0/24"]
    resourcegroupkey = "networking"
    tags = {
      cloud-platform = "Azure"
      app-name       = "data"
      host-group     = "preprod"
      environment    = "preprod"
      owner          = "data"
      CostCenter     = "Not_Defined"
      Project        = "Not_Defined"
      service-type   = "az-rg"
      Role           = "virtual network"
    }
  }

  subnets = {
    pe-subnet = {
      name             = "snet-data-pe-preprod-frc-01"
      address_prefix   = "10.4.0.0/26"
      resourcegroupkey = "networking"
    }
    vm-subnet = {
      name             = "snet-data-vm-preprod-frc-01"
      address_prefix   = "10.4.0.64/26"
      resourcegroupkey = "networking"
    }
  }

  network_watcher = {
    name             = "network-watcher-data-preprod-frc-01"
    resourcegroupkey = "networking"
    tags = {
      cloud-platform = "Azure"
      app-name       = "data"
      host-group     = "preprod"
      environment    = "preprod"
      owner          = "data"
      service-type   = "az-rg"
      Role           = "network watcher"
    }
  }
}

