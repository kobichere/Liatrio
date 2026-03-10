
variable "rg_name" { type = string }
variable "location" { type = string }
variable "name" { type = string }
variable "sku" { type = string }

## for common_tagging
variable "tags" {
  description = "A map of tags to assign to all resources in this module"
  type        = map(string)
  default     = {}
}