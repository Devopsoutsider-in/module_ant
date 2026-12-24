rg = {
  rg1 = {
    name     = "rg-qa"
    location = "Chile Central"
  }
}

vnet = {
  vnet1 = {
    name                = "vnet-qa"
    location            = "Chile Central"
    resource_group_name = "rg-qa"
    address_space       = ["10.1.0.0/16"]
  }
}

snet = {
  snet1 = {
    name                 = "snet-qa"
    resource_group_name  = "rg-qa"
    virtual_network_name = "vnet-qa"
    address_prefixes     = ["10.1.1.0/24"]
  }
}

vm = {
  vm1 = {
    name                = "vm-qa"
    location            = "Chile Central"
    resource_group_name = "rg-qa"
    vnet_name           = "vnet-qa"
    subnet_name         = "snet-qa"
    pip_name            = "pip-qa"
    nsg_name            = "nsg-qa"
    nic_name            = "nic-qa"
    size                = "Standard_B1s"
    admin_username      = "azureuser"
    admin_password      = "ChangeMe@12345"
  }
}
