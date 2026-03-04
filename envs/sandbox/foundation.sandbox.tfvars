# Foundation Layer - Non-Production Environment Configuration
# Location: France Central

environment = "sandbox"
location    = "France Central"

inputs = {
  resource_groups = {
    "rg1" = {
      name     = "rg-data-sandbox-frc-01"
      location = "France Central"
      tags = {
        Environment = "sandbox"
        Purpose     = "data-analytics"
        Team        = "data-engineering"
        CostCenter  = "IT-Analytics"
        Owner       = "data-team@company.com"
      }
    }
  }
  
  virtualnetwork = {
    resourcekey   = "rg1"
    address_space = ["10.1.0.0/16"]  # Different address space for sandbox
    tags = {
      Environment = "sandbox"
      Purpose     = "data-network"
      Team        = "data-engineering"
    }
  }
  
  subnets = {
    "private_endpoint" = {
      name           = "snet-data-pe"
      address_prefix = "10.1.1.0/24"
      purpose        = "private-endpoints"
      tags = {
        Purpose = "data-private-endpoints"
        Tier    = "networking"
      }
    }
  }
}
