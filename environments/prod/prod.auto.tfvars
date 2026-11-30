# Copiez en terraform.tfvars puis adaptez. Aucun secret ici.
aws_region               = "us-east-1"
availability_zones       = ["us-east-1a", "us-east-1b"]
environment              = "prod"
project_name             = "cloud5"
owner                    = "aycha"
vpc_cidr                 = "10.40.0.0/16"
public_subnet_cidrs      = ["10.40.1.0/24", "10.40.2.0/24"]
private_app_subnet_cidrs = ["10.40.11.0/24", "10.40.12.0/24"]
private_db_subnet_cidrs  = ["10.40.21.0/24", "10.40.22.0/24"]
instance_type            = "t3.small"
min_size                 = 2
max_size                 = 4
db_instance_class        = "db.t3.small"
db_multi_az              = true
bucket_suffix            = "aycha2026"