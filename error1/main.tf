resource "azurerm_resource_group" "example" {
  name     = "${var.prefix}-rg"
  location = "East US"
}   
resource "azurerm_virtual_network" "example" {
  name                = "${var.prefix}-vnet"
  address_space       = ["10.0.0.0/16"]
  location            = azurerm_resource_group.example.location
  resource_group_name = azurerm_resource_group.example.name
}
resource "azurerm_subnet" "example" {
  name                 = "${var.prefix}-subnet"
  resource_group_name  = azurerm_resource_group.example.name
  virtual_network_name = azurerm_virtual_network.example.name
  address_prefixes     = ["10.0.1.0/24"]
}
module "ana" {
  source              = "Azure/avm-res-netapp-netappaccount/azurerm"
  version             = "0.2.0"
  location            = azurerm_resource_group.example.location
  name                = "${var.prefix}-ana"
  resource_group_name = azurerm_resource_group.example.name
  backup_policies = {
    backup_policy_1 = {
      name = "policy1"
    }
  }

  backup_vaults = {
    backup_vault_1 = {
      name = "backup_vault_1"
    }

  }
  capacity_pools = {
    "capacity_pool_1" = {
      name          = "capacity_pool_1"
      size          = 4398046511104
      service_level = "Premium"
    }
  }

  volumes = {
    zone_volume_1 = {
      name                  = "zone_volume_1"
      capacity_pool_map_key = "capacity_pool_1"
      subnet_resource_id    = azurerm_subnet.example.id
      service_level         = "Premium"
      volume_size_in_gib    = 50
      zone                  = 1       
      creation_token        = "something"
      backup_policy_map_key = "backup_policy_1"
      backup_vault_map_key  = "backup_vault_1"    
      export_policy_rules = {
        rule_1 = {
          rule_index      = 1
          allowed_clients = ["0.0.0.0/0"]
          chown_mode      = "Restricted"
          cifs            = true
          nfsv3           = true
          nfsv41          = false
          has_root_access = true
          kerberos5i_ro   = false
          kerberos5i_rw   = false
          kerberos5p_ro   = false
          kerberos5p_rw   = false
          kerberos5_ro    = false
          kerberos5_rw    = false
          unix_ro         = false
          unix_rw         = true
        }
      }
    }
  }
}
