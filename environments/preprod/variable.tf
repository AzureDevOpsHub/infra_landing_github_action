variable "rgs" {
  description = "Map of Resource Groups for preprod"
  type = map(object({
    rg_name  = string
    location = string
    tags     = optional(map(string))
  }))
}

variable "vnet_name" {
  description = "Map of Virtual Networks for preprod"
  type = map(object({
    name                = string
    location            = string
    resource_group_name = string
    address_space       = list(string)
    tags                = optional(map(string))
  }))
}

variable "subnets" {
  description = "Map of Subnets for preprod"
  type = map(object({
    subnet_name          = string
    resource_group_name  = string
    virtual_network_name = string
    address_prefixes     = optional(list(string))
  }))
}

variable "public_ip" {
  description = "Map of Public IPs for preprod"
  type = map(object({
    pip_name            = string
    resource_group_name = string
    location            = string
    allocation_method   = string
    sku                 = optional(string)
    tags                = optional(map(string))
  }))
}

variable "storage_accounts" {
  description = "Map of Storage Accounts for preprod"
  type = map(object({
    name                     = string
    resource_group_name      = string
    location                 = string
    account_tier             = string
    account_replication_type = string
    tags                     = optional(map(string))
  }))
}
