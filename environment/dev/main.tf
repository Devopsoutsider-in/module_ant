module "rg" {
  source = "../../module/rg"
  rg     = var.rg
}

module "vnet" {
  source     = "../../module/vnet"
  vnet       = var.vnet
  depends_on = [module.rg]
}

module "snet" {
  source     = "../../module/snet"
  snet       = var.snet
  depends_on = [module.vnet]
}

module "vm" {
  source     = "../../module/vm"
  vm         = var.vm
  depends_on = [module.snet]
}

