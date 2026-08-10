# 🚀 Azure Infrastructure Landing Zone with Terraform & GitHub Actions 🏗️

Welcome to the **Azure Infrastructure Landing Zone** repository! This project provisions scalable, modular, and secure Azure infrastructure using **Terraform** with multi-environment isolation (`preprod` and `prod`) and CI/CD automation via **GitHub Actions**.

---

## 🌟 Key Features

* 📦 **Modular Architecture**: Reusable Terraform modules for core Azure services.
* 🎯 **Multi-Environment Isolation**: Separate environment configurations for `preprod` and `prod`.
* 🛡️ **Production-Ready Security**: Standardized resource naming, tags, and secure configurations.
* ⚡ **Automated Workflow**: CI/CD integration ready for GitHub Actions plan and apply pipelines.
* 🔍 **Clean & Formatted**: Standardized HCL code formatting across all modules and environments.

---

## 🏗️ Infrastructure Architecture

```mermaid
graph TD
    subgraph "🌍 Environments"
        A[environments/preprod 🧪]
        B[environments/prod 🚀]
    end

    subgraph "🧱 Reusable Modules"
        RG[azurerm_resource_group 📁]
        VNET[azurerm_virtual_network 🌐]
        SNET[azurerm_subnet 🔒]
        PIP[azurerm_public_ip 🌐]
        STG[azurerm_storage_account 💾]
    end

    A --> RG
    A --> VNET
    A --> SNET
    A --> PIP
    A --> STG

    B --> RG
    B --> VNET
    B --> SNET
    B --> PIP
    B --> STG
```

---

## 📁 Repository Directory Structure

```text
.
├── 📂 environments/                  # Environment-specific deployment configurations
│   ├── 📂 preprod/                   # Pre-Production Environment
│   │   ├── 📄 main.tf                # Module invocations & dependencies
│   │   ├── 📄 provider.tf            # AzureRM provider configuration
│   │   ├── 📄 terraform.tfvars      # Preprod variable values
│   │   └── 📄 variable.tf           # Preprod variable declarations
│   └── 📂 prod/                      # Production Environment
│       ├── 📄 main.tf                # Module invocations & dependencies
│       ├── 📄 provider.tf            # AzureRM provider configuration
│       ├── 📄 terraform.tfvars      # Production variable values
│       └── 📄 variable.tf           # Production variable declarations
│
├── 📂 modules/                       # Reusable infrastructure modules
│   ├── 📂 azurerm_public_ip/         # Azure Public IP Module
│   │   ├── 📄 main.tf
│   │   └── 📄 variable.tf
│   ├── 📂 azurerm_resource_group/    # Azure Resource Group Module
│   │   ├── 📄 main.tf
│   │   └── 📄 variable.tf
│   ├── 📂 azurerm_storage_account/   # Azure Storage Account Module
│   │   ├── 📄 main.tf
│   │   └── 📄 variable.tf
│   ├── 📂 azurerm_subnet/            # Azure Subnet Module
│   │   ├── 📄 main.tf
│   │   └── 📄 variable.tf
│   └── 📂 azurerm_virtual_network/   # Azure Virtual Network Module
│       ├── 📄 main.tf
│       └── 📄 variable.tf
│
└── 📄 README.md                      # Project documentation
```

---

## 🛠️ Infrastructure Modules Overview

| Icon | Module | Description | Core Attributes |
| :---: | :--- | :--- | :--- |
| 📁 | **azurerm_resource_group** | Manages Azure Resource Groups | `rg_name`, `location`, `tags` |
| 🌐 | **azurerm_virtual_network** | Provisions Virtual Networks | `name`, `location`, `resource_group_name`, `address_space` |
| 🔒 | **azurerm_subnet** | Creates Subnets within VNet | `subnet_name`, `virtual_network_name`, `address_prefixes` |
| 🌐 | **azurerm_public_ip** | Provisions Public IP Addresses | `pip_name`, `location`, `allocation_method`, `sku` |
| 💾 | **azurerm_storage_account** | Provisions Azure Storage Accounts | `name`, `location`, `account_tier`, `account_replication_type` |

---

## 🚀 Quick Start Guide

### 📋 Prerequisites

1. 🛠️ **Terraform CLI** ($\ge$ 1.5.0 installed)
2. 🔑 **Azure CLI** (`az login` authenticated to target subscription)
3. 🐙 **Git**

---

### 💻 Local Deployment Commands

#### 1️⃣ Clone the Repository
```bash
git clone https://github.com/<your-username>/infra_landing_github_action.git
cd infra_landing_github_action
```

#### 2️⃣ Navigate to Target Environment
For **Pre-Production**:
```bash
cd environments/preprod
```
For **Production**:
```bash
cd environments/prod
```

#### 3️⃣ Initialize Terraform
```bash
terraform init
```

#### 4️⃣ Validate Configuration
```bash
terraform validate
```

#### 5️⃣ Run Execution Plan
```bash
terraform plan
```

#### 6️⃣ Apply Infrastructure
```bash
terraform apply
```

---

## ⚙️ CI/CD Pipeline with GitHub Actions 🤖

This repository is designed for automated deployment via **GitHub Actions**.

### 🔐 Required GitHub Repository Secrets

Configure the following secrets under **Settings > Secrets and variables > Actions**:

| Secret Name | Description |
| :--- | :--- |
| `AZURE_CLIENT_ID` | Azure Service Principal App ID |
| `AZURE_TENANT_ID` | Azure Active Directory Tenant ID |
| `AZURE_SUBSCRIPTION_ID` | Target Azure Subscription ID |
| `AZURE_CLIENT_SECRET` | Service Principal Password / Secret |

---

## 🤝 Contributing & Best Practices

- 🎨 Format code with `terraform fmt -recursive` before committing.
- ✅ Validate configurations with `terraform validate`.
- 🔐 Never commit secrets or local state files (`*.tfstate`) to version control.

---

## 📜 License

This project is licensed under the **MIT License**.