# Data Services - Non-Production Environment Configuration
# Location: France Central

environment        = "sandbox"
location          = "France Central"
foundation_rg_key = "rg1"

# Cross-subscription configuration
management_subscription_id           = "12345678-1234-1234-1234-123456789012"  # Replace with actual management subscription ID
connectivity_subscription_id         = "87654321-4321-4321-4321-210987654321"  # Replace with actual connectivity subscription ID
management_log_analytics_workspace_name = "law-management-sandbox-frc-01"      # Non-prod Log Analytics workspace
management_resource_group_name       = "rg-management-sandbox-frc-01"          # Non-prod management resource group
connectivity_dns_resource_group_name = "rg-connectivity-dns-sandbox-frc-01"   # Non-prod DNS resource group

# Fabric configuration - disabled for non-prod to save costs
enable_fabric = true
fabric_capacity_sku = "F2"
fabric_admin_members = [
  # "data-admin@company.com",
  # "analytics-lead@company.com"
]

# Allow specific IP ranges for non-prod access
allowed_ip_ranges = [
  # "203.0.113.0/24",  # Example: Office network
  # "198.51.100.0/24"  # Example: VPN network
]

# Shorter retention for non-prod to save costs
log_retention_days = 30

# Non-production tags
common_tags = {
  Environment = "sandbox"
  Project     = "data-analytics"
  ManagedBy   = "terraform"
  Team        = "data-engineering"
  CostCenter  = "IT-Analytics-sandbox"
  Owner       = "data-team@company.com"
}

# Storage configuration - LRS for non-prod cost optimization
storage_account_config = {
  account_tier             = "Standard"
  account_replication_type = "LRS"  # Local redundancy for cost savings in non-prod
  enable_large_file_share  = true
  enable_https_traffic     = true
  min_tls_version         = "TLS1_2"
}
