module "networking" {
  source = "./modules/networking"

  project_name = var.project_name
  environment  = var.environment
  owner        = var.owner
}
module "compute" {

  source = "./modules/compute"

  project_name = var.project_name
  environment  = var.environment
  owner        = var.owner

  vpc_id           = module.networking.vpc_id
  public_subnet_id = module.networking.public_subnet_id

  my_ip = var.my_ip
}
module "monitoring" {
  source = "./modules/monitoring"

  project_name = var.project_name
  environment  = var.environment
  owner        = var.owner
  instance_id  = module.compute.instance_id
  email        = var.email
}
module "compliance" {

  source = "./modules/compliance"

  project_name = var.project_name
  environment  = var.environment
  owner        = var.owner

}
module "backup" {
  source = "./modules/backup"

  project_name = var.project_name
  environment  = var.environment
  owner        = var.owner
  instance_id  = module.compute.instance_id
}
module "dashboard" {

  source = "./modules/dashboard"

  project_name = var.project_name
  environment  = var.environment
  owner        = var.owner

  instance_id = module.compute.instance_id

  aws_region            = var.aws_region
  cloudwatch_alarm_name = module.monitoring.cloudwatch_alarm_name

}
