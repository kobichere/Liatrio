
variable "rg_name" { type = string }
variable "location" { type = string }
variable "name" { type = string }
variable "dns_prefix" { type = string }
variable "subnet_id" { type = string }
variable "node_count" { type = number }
variable "vm_size" { type = string }
variable "log_analytics_id" { type = string }

variable "tags" {
  description = "A map of tags to assign to all resources in this module"
  type        = map(string)
  default     = {}
}
