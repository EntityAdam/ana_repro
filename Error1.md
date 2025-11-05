# Error 1

## Setup

### providers.tf

Change your subscription ID

### terraform.tfvars

Change the prefix for global uniqueness

## Repro

```sh
cd error1\
terraform init
terraform plan
```

## Error message

```hcl
╷
│ Error: Invalid configuration
│
│   with module.ana.module.volumes["zone_volume_1"].azapi_resource.anf_capacity_pool_volume,
│   on .terraform\modules\ana\modules\volume\main.volume.tf line 1, in resource "azapi_resource" "anf_capacity_pool_volume":
│    1: resource "azapi_resource" "anf_capacity_pool_volume" {
│
│ embedded schema validation failed: the argument "body" is invalid:
│ `properties.creationToken` is invalid, string does not match pattern ^[a-zA-Z][a-zA-Z0-9\-]{0,79}$        
│  You can try to update `azapi` provider to the latest version or disable the validation using the feature flag `schema_validation_enabled = false` within the resource block
```

## Resolution

> https://github.com/Azure/terraform-azurerm-avm-res-netapp-netappaccount/pull/23
