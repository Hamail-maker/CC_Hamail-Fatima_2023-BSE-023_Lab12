provider "aws" {
  region                  = "me-central-1"   # <-- set your AWS region
  shared_config_files      = ["~/.aws/config"]
  shared_credentials_files = ["~/.aws/credentials"]
}

# VPC
resource "aws_vpc" "myapp_vpc" {
  cidr_block = var.vpc_cidr_block

  tags = {
    Name = "${var.env_prefix}-vpc"
  }
}

# Subnet module
module "myapp-subnet" {
  source = "./modules/subnet"

  vpc_id                 = aws_vpc.myapp_vpc.id
  subnet_cidr_block      = var.subnet_cidr_block
  availability_zone      = var.availability_zone
  env_prefix             = var.env_prefix
  default_route_table_id = aws_vpc.myapp_vpc.default_route_table_id
}

# Get the latest Amazon Linux 2 AMI dynamically
data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }
}
module "myapp-webserver" {
  source            = "./modules/webserver"
  env_prefix        = var.env_prefix
  instance_type     = var.instance_type
  availability_zone = var.availability_zone
  vpc_id            = aws_vpc.myapp_vpc.id
  subnet_id         = module.myapp-subnet.subnet_id
  script_path       = "./entry-script.sh"
  instance_suffix   = "0"
  ami_id            = data.aws_ami.amazon_linux.id
  public_key = var.public_key
  # ✅ pass key pair name
  my_ip             = local.my_ip
key_name = aws_key_pair.web_key.key_name

}

resource "aws_key_pair" "web_key" {
  key_name   = "terraform-key"
  public_key = file(var.public_key)
}


module "myapp-web-1" {
  source            = "./modules/webserver"
  env_prefix        = var.env_prefix
  instance_type     = var.instance_type
  availability_zone = var.availability_zone
  public_key        = var.public_key
  my_ip             = local.my_ip
  vpc_id            = aws_vpc.myapp_vpc.id
  subnet_id = module.myapp-subnet.subnet_id
  script_path       = "./apache.sh"
  instance_suffix   = "1"
ami_id = data.aws_ami.amazon_linux.id
key_name = aws_key_pair.web_key.key_name

}
module "myapp-web-2" {
  source            = "./modules/webserver"
  env_prefix        = var.env_prefix
  instance_type     = var.instance_type
  availability_zone = var.availability_zone
  public_key        = var.public_key
  my_ip             = local.my_ip
  vpc_id            = aws_vpc.myapp_vpc.id
  subnet_id         = module.myapp-subnet.subnet_id
  script_path       = "./apache.sh"
  instance_suffix   = "2"
ami_id = data.aws_ami.amazon_linux.id
key_name = aws_key_pair.web_key.key_name

}
