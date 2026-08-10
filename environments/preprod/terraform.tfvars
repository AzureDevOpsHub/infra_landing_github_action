rgs = {
  "preprod_rg_01" = {
    rg_name  = "rg-preprod-eastus-01"
    location = "East US"
    tags = {
      environment = "preprod"
      managed_by  = "terraform"
    }
  }
 "qa_rg_01" = {
    rg_name  = "rg-qa-eastus-01"
    location = "East US"
    tags = {
      environment = "qa"
      managed_by  = "terraform"
    }
  }

}

vnet_name = {
  "preprod_vnet_01" = {
    name                = "vnet-preprod-eastus-01"
    location            = "East US"
    resource_group_name = "rg-preprod-eastus-01"
    address_space       = ["10.1.0.0/16"]
    tags = {
      environment = "preprod"
    }
  }
}

subnets = {
  "preprod_subnet_01" = {
    subnet_name          = "snet-preprod-app-01"
    resource_group_name  = "rg-preprod-eastus-01"
    virtual_network_name = "vnet-preprod-eastus-01"
    address_prefixes     = ["10.1.1.0/24"]
  }
}

public_ip = {
  "preprod_pip_01" = {
    pip_name            = "pip-preprod-eastus-01"
    resource_group_name = "rg-preprod-eastus-01"
    location            = "East US"
    allocation_method   = "Static"
    sku                 = "Standard"
    tags = {
      environment = "preprod"
    }
  }
}

storage_accounts = {
  "preprod_stg_01" = {
    name                     = "stpreprodeastus001"
    resource_group_name      = "rg-preprod-eastus-01"
    location                 = "East US"
    account_tier             = "Standard"
    account_replication_type = "LRS"
    tags = {
      environment = "preprod"
    }
  }
}
