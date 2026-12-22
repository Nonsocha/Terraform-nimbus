resource "azurerm_resource_group" "nimbus_rg" {
  name     = var.resource_group_name
  location = var.location

 #lifecycle {
 # create_before_destroy = true
#}
  tags = {
    Environment = var.environment
  }
}
