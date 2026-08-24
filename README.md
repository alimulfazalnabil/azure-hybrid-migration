# Azure Cloud Migration & Hybrid Infrastructure Platform

An enterprise-grade hybrid cloud deployment architecture designed to securely bridge on-premises data centers with Azure via site-to-site connectivity, automated backup vaults, and unified cloud monitoring.

## 📐 Architecture Topology

```
[On-Premises Datacenter] ➔ [Local Network Gateway] ➔ [Site-to-Site VPN Gateway] ➔ [Azure VNet (Secure Subnets)] ➔ [Migrated Windows/Linux VMs + Recovery Services Vault + Azure Monitor]
```

## 🚀 Key Features

- **Secure Hybrid Tunneling:** High-availability Virtual Network Gateways providing encrypted site-to-site connectivity to on-premises networks.
- **Disaster Recovery & Backup:** Automated point-in-time recovery via Azure Recovery Services Vaults with daily backup policies.
- **Migrated Workloads:** Modular provisioning of Windows and Linux migration target VMs, backup-protected out of the box.
- **Infrastructure as Code:** Fully modular Terraform configurations managed through OIDC-secured GitHub Actions pipelines — no long-lived Azure credentials.

## 📂 Repository Structure

```
azure-hybrid-migration/
├── .github/
│   └── workflows/
│       └── migration-infra-deploy.yml   # OIDC Terraform deployment pipeline
├── terraform/
│   ├── modules/
│   │   ├── vpn_gateway/                 # Virtual Network Gateway & Local Gateway
│   │   ├── recovery_vault/              # Azure Backup & DR vault
│   │   └── hybrid_vm/                   # Windows/Linux migration target VMs
│   └── environments/
│       └── prod/
│           ├── backend.tf
│           ├── main.tf
│           ├── variables.tf
│           └── terraform.tfvars
└── README.md
```

## 🧩 Modules

| Module | Purpose |
| --- | --- |
| `vpn_gateway` | Provisions the Azure Virtual Network Gateway, a Local Network Gateway representing the on-premises site, and the IPsec site-to-site connection between them. |
| `recovery_vault` | Provisions a Recovery Services Vault and a daily VM backup policy for automated disaster recovery. |
| `hybrid_vm` | Provisions migrated Windows/Linux VMs with NICs and registers them for backup protection against the Recovery Services Vault. |

## ⚙️ Deployment Pipeline

`.github/workflows/migration-infra-deploy.yml` authenticates to Azure via OIDC (`azure/login`) — no client secrets are stored in the repository. On pushes to `main` that touch `terraform/**`, the pipeline runs `terraform init`, `validate`, `plan`, and `apply` from `terraform/environments/prod`.

Required repository secrets:

- `AZURE_CLIENT_ID`
- `AZURE_TENANT_ID`
- `AZURE_SUBSCRIPTION_ID`

## 🏗️ Getting Started

```bash
cd terraform/environments/prod
terraform init
terraform plan
terraform apply
```

Update `terraform.tfvars` with your subscription-specific values (resource group, region, VNet/subnet IDs, on-premises gateway IP/address space, and VM sizing) before applying.
