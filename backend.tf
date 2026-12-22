 terraform{
   backend "azurerm"{
 resource_group_name = "nimbus-new"
 storage_account_name = "nimbusstorage123"
 container_name = "tfstate"
 key        = "nimbus-key-vault"
    }

 }