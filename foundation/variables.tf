variable "inputs" {
  description = "varibales for all resources"
  type = object({
    default_location = string
    environment      = string
    location_code    = string
    resource_groups = map(object({
      name = string
      tags = map(string)
    }))

    vnet = object({
      address_space    = list(string)
      tags             = map(string)
      resourcegroupkey = string
    })

    subnets = map(object({
      name           = string
      address_prefix = string
      subnet_delegation = optional(object({
        name = string
        service_delegation = object({
          name    = string
          actions = list(string)
        })
      }))
    }))

    network_watcher = object({
      name             = string
      tags             = map(string)
      resourcegroupkey = string
    })
  })
}
