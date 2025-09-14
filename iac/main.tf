module "s3_frontend" {
  source       = "./modules/s3-frontend"
  project      = var.project
  environment  = var.environment
}

module "ec2_backend" {
  source        = "./modules/ec2-backend"
  ami_id        = var.backend_ami_id
  instance_type = var.backend_instance_type
  subnet_id     = var.subnet_id
  vpc_id        = var.vpc_id
  project       = var.project
  environment   = var.environment
  key_name              = var.key_name 
}
