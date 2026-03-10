---
## For Istio AKS add-on

# Enable Istio add-on; then enable external ingress gateway (public IP)
```bash
az aks mesh enable --resource-group king-rg --name king-aks
az aks mesh enable-ingress-gateway --resource-group king-rg --name king-aks --ingress-gateway-type external
kubectl get svc aks-istio-ingressgateway-external -n aks-istio-ingress

az aks show -g king-rg -n king-aks --query "addonProfiles.istio"
az aks show -g king-rg -n king-aks --query "addonProfiles.acr.enabled"

az aks update --resource-group king-rg --name king-aks --attach-acr kingacr
```
---

# king Cloud Modernization (Liatrio DevOps Exercise)

This repo shows my platform cloud plan:
- Infra as Code (Terraform) for Azure RG/VNet/AKS/ACR/Log Analytics.
- A minimal REST app exposed via Istio Gateway on AKS.
- Azure DevOps pipeline: tests, build/push, deploy manifests, smoke test.

## Prereqs
- Azure subscription + Owner/Contributor role.
- Terraform >= 1.4; Azure CLI; kubectl.
- Azure DevOps project with service connections:
  - Azure Resource Manager (subscription)
  - Docker Registry (ACR)
  - Kubernetes (kubeconfig)

## Deploy (Terraform)
```bash
cd terraform
terraform init
terraform apply -auto-approve
```