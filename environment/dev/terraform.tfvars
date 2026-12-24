rg = {
  rg1 = {
    name     = "rg-dev"
    location = "Chile Central"
  }
}

vnet = {
  vnet1 = {
    name                = "vnet-dev"
    location            = "Chile Central"
    resource_group_name = "rg-dev"
    address_space       = ["10.0.0.0/16"]
  }
}

snet = {
  snet1 = {
    name                 = "snet-dev"
    resource_group_name  = "rg-dev"
    virtual_network_name = "vnet-dev"
    address_prefixes     = ["10.0.1.0/24"]
  }
}

vm = {
  vm1 = {
    name                = "vm-dev"
    location            = "Chile Central"
    resource_group_name = "rg-dev"
    vnet_name           = "vnet-dev"
    subnet_name         = "snet-dev"
    pip_name            = "pip-dev"
    nsg_name            = "nsg-dev"
    nic_name            = "nic-dev"
    size                = "Standard_D2s_v5"
    image_publisher     = "Canonical"
    image_offer         = "ubuntu-24_04-lts"
    image_sku           = "server"
    image_version       = "latest"
    admin_username      = "azureuser"
    admin_password      = "ChangeMe@12345"
  }
}

