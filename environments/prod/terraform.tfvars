rgs = {
  "prod_rg_01" = {
    rg_name  = "rg-prod-eastus-01"
    location = "East US"
    tags = {
      environment = "prod"
      managed_by  = "terraform"
    }
  }
}

vnet_name = {
  "prod_vnet_01" = {
    name                = "vnet-prod-eastus-01"
    location            = "East US"
    resource_group_name = "rg-prod-eastus-01"
    address_space       = ["10.0.0.0/16"]
    tags = {
      environment = "prod"
    }
  }
}

subnets = {
  "prod_subnet_01" = {
    subnet_name          = "snet-prod-app-01"
    resource_group_name  = "rg-prod-eastus-01"
    virtual_network_name = "vnet-prod-eastus-01"
    address_prefixes     = ["10.0.1.0/24"]
  }
}

public_ip = {
  "prod_pip_01" = {
    pip_name            = "pip-prod-eastus-01"
    resource_group_name = "rg-prod-eastus-01"
    location            = "East US"
    allocation_method   = "Static"
    sku                 = "Standard"
    tags = {
      environment = "prod"
    }
  }
}

storage_accounts = {
  "prod_stg_01" = {
    name                     = "stprodeastus001"
    resource_group_name      = "rg-prod-eastus-01"
    location                 = "East US"
    account_tier             = "Standard"
    account_replication_type = "GRS"
    tags = {
      environment = "prod"
    }
  }
}
