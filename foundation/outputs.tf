output "resource_groups" {
  description = "Resource group information"
  value = {
    for k, v in module.resource_groups : k => {
      name     = v.name
      location = v.location
      id       = v.id
    }
  }
}

output "virtual_network" {
  description = "Virtual network information"
  value = {
    name                = module.data_vnet.name
    id                  = module.data_vnet.id
    resource_group_name = module.data_vnet.resource_group_name
    address_space       = module.data_vnet.address_space
  }
}

output "subnets_details" {
  description = "Detailed information for all subnets"
  value = {
    for key, subnet in module.data_subnet : key => {
      id             = subnet.id
    }
  }
}


output "network_watcher_id" {
  description = "The Azure resource id of the Network Watcher"
  value       = module.network_watcher.network_watcher_id
}

output "network_watcher" {
  description = "Network Watcher information"
  value = {
    name                = module.network_watcher.network_watcher_name
    id                  = module.network_watcher.network_watcher_id
    resource_group_name = module.network_watcher.network_watcher_resource_group_name
  }
}

