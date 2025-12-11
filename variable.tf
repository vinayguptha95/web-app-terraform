variable "location" {
  description = "The Azure region where resources will be created."
  type        = string
  default     = "canadacentral"
  
}
variable "subscription_id" {
  description = "The Subscription ID for Azure"
  type        = string
}
variable "tenant_id" {
  description = "The Tenant ID for Azure"
  type        = string
}
variable "client_id" {
  description = "The Client ID for Azure"
  type        = string
}
variable "client_secret" {
  description = "The Client Secret for Azure"
  type        = string
  sensitive   = true
}
variable "resource_group_name" {
  description = "The name of the resource group"
  type        = string
  default     = "web-app-rg"
  
}