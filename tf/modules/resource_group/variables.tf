
variable "name" { type = string }
variable "location" { type = string }
variable "tags" {
  description = "A map of tags to assign to all resources in this module"
  type        = map(string)
  default     = {}
}