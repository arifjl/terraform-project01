module "rg" {
  source = "../../Modules/azurerm_resource_group"
  rg     = var.rg
}

module "stg" {
  depends_on = [module.rg]
  source     = "../../Modules/azurerm_storage_account"
  stg        = var.stg

}
