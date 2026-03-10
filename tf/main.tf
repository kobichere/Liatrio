locals {
  common_tags = {
    Environment = var.environment
    Project     = var.project
    ManagedBy   = var.managedby
    CostCenter  = var.costcenter
  }
}

module "rg" {
  source   = "./modules/resource_group"
  name     = "${var.prefix}-rg"
  location = var.location

  tags = local.common_tags
}


module "net" {
  source      = "./modules/network"
  rg_name     = module.rg.name
  location    = var.location
  vnet_name   = "${var.prefix}-vnet"
  cidr        = "10.10.0.0/16"
  subnet_name = "${var.prefix}-subnet"
  subnet_cidr = "10.10.0.0/24"
  // ##app gw snet
  // appgw_snet_name = "app-gw-subnet"
  // appgw_snet_cidr = "10.10.2.0/24"
}

module "acr" {
  source   = "./modules/acr"
  rg_name  = module.rg.name
  location = var.location
  name     = "${var.prefix}acr"
  sku      = "Basic"

  tags = local.common_tags

}

module "log" {
  source   = "./modules/log_analytics"
  rg_name  = module.rg.name
  location = var.location
  name     = "${var.prefix}-law"
}

module "aks" {
  source           = "./modules/aks"
  rg_name          = module.rg.name
  location         = var.location
  name             = "${var.prefix}-aks"
  dns_prefix       = var.dns_prefix
  subnet_id        = module.net.subnet_id
  node_count       = var.node_count
  vm_size          = var.vm_size
  log_analytics_id = module.log.workspace_id

  tags = local.common_tags
}

module "rbac" {
  source       = "./modules/rbac"
  scope        = module.acr.id
  principal_id = module.aks.kubelet_object_id
  role_name    = "AcrPull"
}
