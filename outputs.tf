output "production_url" {
  value = "https://${azurerm_app_service.as.default_site_hostname}"
}

output "staging_url" {
  value = "https://${azurerm_app_service_slot.slot.default_site_hostname}"
}

