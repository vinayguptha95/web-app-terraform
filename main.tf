#created a resource group
resource "azurerm_resource_group" "rg" {
  name     = var.resource_group_name
  location = var.location

}
#created a storage account for backend
resource "azurerm_storage_account" "sa" {
  name                     = "tfbackendvinay09052000"  # must be globally unique, lowercase
  resource_group_name      = azurerm_resource_group.rg.name
  location                 = azurerm_resource_group.rg.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
}
#created a storage container for backend
resource "azurerm_storage_container" "container" {
  name                  = "tfstate"
  storage_account_name  = azurerm_storage_account.sa.name
  container_access_type = "private"
}
#created an app service plan
resource "azurerm_app_service_plan" "asp"{
  name                = "app-service-plan-vinay09052000"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  sku {
    tier = "Standard"
    size = "S1"
  }
}
#created a web app
resource "azurerm_app_service" "as"{
  name                = "web-app-vinay09052000"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  app_service_plan_id = azurerm_app_service_plan.asp.id
 
}

#created a deployment slot for the web app
resource "azurerm_app_service_slot" "slot" {
  name                = "web-app-staging"
  location            = azurerm_resource_group.rg.location
  resource_group_name = azurerm_resource_group.rg.name
  app_service_name    = azurerm_app_service.as.name
  app_service_plan_id = azurerm_app_service_plan.asp.id
  
}
##############################
# ZIP Deployment for Production (local-exec)
##############################
resource "null_resource" "deploy_prod" {
  provisioner "local-exec" {
    command = "az webapp deploy --resource-group ${azurerm_resource_group.rg.name} --name ${azurerm_app_service.as.name} --src-path C:/fractalTraining/terraform-webapp/v1_better_ui.zip --type zip"
  }

  depends_on = [azurerm_app_service.as]
}

##############################
# ZIP Deployment for Staging Slot (local-exec)
##############################
resource "null_resource" "deploy_staging" {
  provisioner "local-exec" {
    command = "az webapp deploy --resource-group ${azurerm_resource_group.rg.name} --name ${azurerm_app_service.as.name} --slot ${azurerm_app_service_slot.slot.name} --src-path C:/fractalTraining/terraform-webapp/v2_better_ui.zip --type zip"
  }

  depends_on = [azurerm_app_service_slot.slot]
}

/*
##############################
# 8. Optional: Slot Swap for Blue/Green Deployment
##############################
resource "azurerm_web_app_active_slot" "swap" {
  slot_id = azurerm_app_service_slot.slot.id

  # Optional: make sure the slot is deployed before swapping
  depends_on = [
  null_resource.deploy_prod,
  null_resource.deploy_staging
]

}
*/