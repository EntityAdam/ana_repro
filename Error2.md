# Error 2

For your convenience, I have included the changes from my PR and checked them into the repo:

> https://github.com/Azure/terraform-azurerm-avm-res-netapp-netappaccount/pull/23

## Setup

### providers.tf

Change your subscription ID

### terraform.tfvars

Change the prefix for global uniqueness

## Repro

```sh
cd error2\
terraform init
terraform plan
terraform apply --auto-approve
terraform destroy
```

## Error

```hcl
Error: Failed to create/update resource
│
│   with module.anf-combined.module.volumes["zone-volume-1"].azapi_resource.anf_capacity_pool_volume,
│   on .terraform\modules\anf-combined\modules\volume\main.volume.tf line 1, in resource "azapi_resource" "anf_capacity_pool_volume":
│    1: resource "azapi_resource" "anf_capacity_pool_volume" {
│
│ creating/updating Resource: (ResourceId
│ "/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/Microsoft.NetApp/netAppAccounts/{netAppAccountName}/capacityPools/anfcap01/volumes/volume-1" /   
│ Api Version "2024-07-01"): PUT
│ [https://management.usgovcloudapi.net/subscriptions/{subscriptionId}/resourceGro…](https://management.usgovcloudapi.net/subscriptions/{subscriptionId}/resourceGroups/{resourceGroupName}/providers/Microsoft.NetApp/netAppAccounts/{netAppAccountName}/capacityPools/anfcap01/volumes/volume-1)
│ --------------------------------------------------------------------------------
│ RESPONSE 400: 400 Bad Request
│ ERROR CODE: DeserializationError
│ --------------------------------------------------------------------------------
│ {
│   "error": {
│     "code": "DeserializationError",
│     "message": "Input for volumeProperties was not accepted. Please review the following messages and try again: - Error converting value {null} to type 'boolean'. Path 'dataProtection.backup.policyEnforced'."     
│   }
│ }
│ --------------------------------------------------------------------------------
```
