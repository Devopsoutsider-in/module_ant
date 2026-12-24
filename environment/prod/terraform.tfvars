rg = {
  rg1 = {
    name     = "rg-prod"
    location = "Chile Central"
  }
}

vnet = {
  vnet1 = {
    name                = "vnet-prod"
    location            = "Chile Central"
    resource_group_name = "rg-prod"
    address_space       = ["10.2.0.0/16"]
  }
}

snet = {
  snet1 = {
    name                 = "snet-prod"
    resource_group_name  = "rg-prod"
    virtual_network_name = "vnet-prod"
    address_prefixes     = ["10.2.1.0/24"]
  }
}

vm = {
  vm1 = {
    name                = "vm-prod"
    location            = "Chile Central"
    resource_group_name = "rg-prod"
    vnet_name           = "vnet-prod"
    subnet_name         = "snet-prod"
    pip_name            = "pip-prod"
    nsg_name            = "nsg-prod"
    nic_name            = "nic-prod"
    size                = "Standard_B1s"
    admin_username      = "azureuser"
    admin_password      = "ChangeMe@12345"
  }
}
