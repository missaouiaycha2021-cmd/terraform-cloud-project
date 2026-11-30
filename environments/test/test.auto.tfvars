# Copiez en terraform.tfvars puis adaptez. Aucun secret ici.
aws_region               = "us-east-1"
availability_zones       = ["us-east-1a", "us-east-1b"]
environment              = "test"
project_name             = "cloud5"
owner                    = "aycha"
vpc_cidr                 = "10.30.0.0/16"
public_subnet_cidrs      = ["10.30.1.0/24", "10.30.2.0/24"]
private_app_subnet_cidrs = ["10.30.11.0/24", "10.30.12.0/24"]
private_db_subnet_cidrs  = ["10.30.21.0/24", "10.30.22.0/24"]
instance_type            = "t3.micro"
min_size                 = 2
max_size                 = 3
db_instance_class        = "db.t3.micro"
db_multi_az              = false
bucket_suffix            = "aycha2026"