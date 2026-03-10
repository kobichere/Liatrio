
resource "azurerm_kubernetes_cluster" "aks" {
  name                = var.name
  location            = var.location
  resource_group_name = var.rg_name
  dns_prefix          = var.dns_prefix

  default_node_pool {
    name                 = "system"
    node_count           = var.node_count
    vm_size              = var.vm_size
    vnet_subnet_id       = var.subnet_id
    type                 = "VirtualMachineScaleSets"
    orchestrator_version = null

    # Re-enable autoscaling that was added manually
    auto_scaling_enabled = true
    min_count            = 1
    max_count            = 3

    # Re-add upgrade settings - that was added manually
    upgrade_settings {
      max_surge = "10%"
    }
  }

  identity { type = "SystemAssigned" }

  oms_agent {
    log_analytics_workspace_id = var.log_analytics_id
  }

  service_mesh_profile {
    mode                             = "Istio"
    revisions                        = ["asm-1-26"]
    external_ingress_gateway_enabled = true
  }

  network_profile {
    network_plugin    = "azure"
    load_balancer_sku = "standard"
  }

  tags = var.tags
}
