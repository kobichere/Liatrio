
variable "location" {
  type = string
  # default = "eastus"
}
variable "prefix" {
  type = string
  # default = "king"
}
variable "dns_prefix" {
  type = string
  # default = "kingaks"
}
variable "node_count" {
  type = number
  # default = 1
}
variable "vm_size" {
  type = string
  # default = "Standard_B2s"
}

## variables for provider terraform
variable "subscription_id" {
  type    = string
  default = null
}
variable "tenant_id" {
  type    = string
  default = null
}

## common tagging
variable "environment" { type = string }
variable "project" { type = string }
variable "managedby" { type = string }
variable "costcenter" { type = string }
