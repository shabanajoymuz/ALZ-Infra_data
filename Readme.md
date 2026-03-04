# Data Services Infrastructure

This repository contains Terraform configurations for deploying Azure data services infrastructure including Data Lake, Microsoft Fabric, and associated networking components.

## 🏗️ Architecture Overview

```
┌─────────────────────────────────────────────────────────────┐
│                    Data Services Infrastructure              │
├─────────────────────────────────────────────────────────────┤
│  Foundation Layer                                           │
│  ├── Resource Groups                                        │
│  ├── Virtual Network                                        │
│  ├── Subnets (Private Endpoints)                           │
│  └── Network Watcher                                        │
├─────────────────────────────────────────────────────────────┤
│  Data Services Layer                                        │
│  ├── Data Lake Storage Gen2                                │
│  ├── Microsoft Fabric Capacity (optional)                  │
│  ├── Private Endpoints                                      │
│  └── Diagnostic Settings                                    │
├─────────────────────────────────────────────────────────────┤
│  Cross-Subscription Integration                             │
│  ├── Management Sub: Log Analytics                         │
│  └── Connectivity Sub: Private DNS Zones                   │
└─────────────────────────────────────────────────────────────┘
```

## 📁 Repository Structure

```
.
├── foundation/                 # Foundation layer (networking, RGs)
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   └── terraform.tfvars.example
├── data-services/             # Data services layer (storage, fabric)
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   └── terraform.tfvars.example
└── envs/                      # Environment-specific configurations
    └── nonprod/
        ├── foundation.nonprod.tfvars
        └── data.nonprod.tfvars
```

## 🚀 Getting Started

### Prerequisites

- Terraform >= 1.0
- Azure CLI
- Appropriate Azure subscriptions:
  - **Data subscription** (where resources will be deployed)
  - **Management subscription** (for Log Analytics)
  - **Connectivity subscription** (for DNS zones)

### Authentication

```bash
# Login to Azure
az login

# Set the data subscription as default
az account set --subscription "<data-subscription-id>"
```

### Deployment Steps

#### 1. Deploy Foundation Layer

```bash
# Navigate to foundation directory
cd foundation/

# Copy and customize variables
cp terraform.tfvars.example terraform.tfvars
# Edit terraform.tfvars with your values

# For non-production
terraform init
terraform plan -var-file="../envs/nonprod/foundation.nonprod.tfvars"
terraform apply -var-file="../envs/nonprod/foundation.nonprod.tfvars"
```

#### 2. Deploy Data Services Layer

```bash
# Navigate to data-services directory
cd ../data-services/

# Copy and customize variables
cp terraform.tfvars.example terraform.tfvars
# Edit terraform.tfvars with your subscription IDs and resource names

# For non-production
terraform init
terraform plan -var-file="../envs/nonprod/data.nonprod.tfvars"
terraform apply -var-file="../envs/nonprod/data.nonprod.tfvars"
```

## ⚙️ Configuration

### Required Variables

#### Foundation Layer
- `environment` - Environment name (e.g., "nonprod", "prod")
- `location` - Azure region (e.g., "France Central")
- `inputs.resource_groups` - Resource group definitions
- `inputs.virtualnetwork` - Virtual network configuration
- `inputs.subnets` - Subnet definitions

#### Data Services Layer
- `management_subscription_id` - Management subscription ID
- `connectivity_subscription_id` - Connectivity subscription ID
- `management_log_analytics_workspace_name` - Log Analytics workspace name
- `management_resource_group_name` - Management resource group name
- `connectivity_dns_resource_group_name` - DNS resource group name

### Optional Configuration

- `enable_fabric` - Enable Microsoft Fabric capacity (default: false)
- `fabric_capacity_sku` - Fabric capacity SKU (F2, F4, F8, etc.)
- `fabric_admin_members` - List of admin users for Fabric
- `allowed_ip_ranges` - IP ranges allowed to access storage
- `log_retention_days` - Log retention period in days

## 🌍 Multi-Environment Support

### Environment-Specific Configurations

#### Non-Production
- **Cost-optimized** settings (LRS storage, disabled Fabric)
- **Shorter retention** periods (30 days)
- **Different IP ranges** (`10.1.x.x`)

#### Production (Future)
- **High availability** settings (GRS storage, enabled Fabric)
- **Longer retention** periods (90+ days)
- **Production IP ranges** (`10.0.x.x`)

### Deployment Commands by Environment

```bash
# Non-Production
terraform apply -var-file="envs/nonprod/foundation.nonprod.tfvars"
terraform apply -var-file="envs/nonprod/data.nonprod.tfvars"

# Production (when ready)
terraform apply -var-file="envs/prod/foundation.prod.tfvars"
terraform apply -var-file="envs/prod/data.prod.tfvars"
```

## 🔒 Security Features

### Network Security
- **Private endpoints** for all data access
- **Denied public access** to storage accounts
- **Private DNS resolution** through connectivity subscription

### Cross-Subscription Integration
- **Centralized logging** in management subscription
- **Centralized DNS** in connectivity subscription
- **Proper RBAC** for cross-subscription access

### Data Protection
- **TLS 1.2 minimum** encryption
- **Network rules** restricting access
- **Diagnostic logging** for audit trails

## 💰 Cost Optimization

### Non-Production
- **LRS storage** replication (vs GRS)
- **Fabric disabled** by default
- **Shorter log retention** (30 days)
- **Smaller resource sizes**

### Production Considerations
- **GRS storage** for business continuity
- **Fabric capacity** for advanced analytics
- **Extended retention** for compliance
- **Appropriate sizing** for workloads

## 🔧 Maintenance

### Adding New Subnets
Edit the `subnets` map in your tfvars file:

```hcl
subnets = {
  "private_endpoint" = { ... }
  "new_subnet" = {
    name           = "snet-new-purpose"
    address_prefix = "10.1.2.0/24"
    purpose        = "new-purpose"
    tags = { ... }
  }
}
```

### Enabling Fabric
Set in your tfvars file:

```hcl
enable_fabric = true
fabric_capacity_sku = "F4"  # Adjust based on needs
fabric_admin_members = [
  "user1@company.com",
  "user2@company.com"
]
```

## 📊 Outputs

### Foundation Layer
- `resource_groups` - Resource group information
- `virtual_network` - Virtual network details
- `subnets` - Subnet information
- `network_summary` - High-level network overview

### Data Services Layer
- `data_lake_storage` - Storage account details
- `data_lake_private_endpoint` - Private endpoint information
- `fabric_capacity` - Fabric capacity details (if enabled)
- `data_services_summary` - Complete service overview

## 🆘 Troubleshooting

### Common Issues

1. **Cross-subscription access denied**
   - Verify subscription IDs are correct
   - Ensure proper RBAC permissions
   - Check provider aliases are configured

2. **Private endpoint connectivity**
   - Verify DNS zone exists in connectivity subscription
   - Check subnet has sufficient IP addresses
   - Validate network security groups

3. **Fabric deployment failures**
   - Verify Fabric is available in your region
   - Check admin members have proper permissions
   - Ensure appropriate SKU is selected

### Debug Commands

```bash
# Check Terraform state
terraform state list
terraform state show <resource>

# Validate configuration
terraform validate
terraform plan

# Check Azure resources
az resource list --resource-group <rg-name>
az storage account show --name <storage-name>
```

## 📚 Additional Resources

- [Azure Data Lake Storage Gen2 Documentation](https://docs.microsoft.com/en-us/azure/storage/blobs/data-lake-storage-introduction)
- [Microsoft Fabric Documentation](https://docs.microsoft.com/en-us/fabric/)
- [Terraform Azure Provider Documentation](https://registry.terraform.io/providers/hashicorp/azurerm/latest/docs)
- [Azure Landing Zone Documentation](https://docs.microsoft.com/en-us/azure/cloud-adoption-framework/ready/landing-zone/)

## 🤝 Contributing

1. Create feature branch
2. Make changes
3. Test in non-production environment
4. Submit pull request
5. Deploy to production after approval

---

**Contact**: data-team@company.com  
**Team**: Data Engineering  
**Last Updated**: January 2025
