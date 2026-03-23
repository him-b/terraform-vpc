module "main"{
  source = "./modules/vpc"
  env_name = var.env_name
  subnewbit = var.subnewbit
  tags = var.tags
}