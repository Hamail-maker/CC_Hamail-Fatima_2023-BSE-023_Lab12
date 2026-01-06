variable "vpc_id" {}

variable "subnet_cidr_block" {}

variable "availability_zone" {
  description = "The AZ to deploy the subnet"
  default     = "me-central-1a"   # ✅ your correct region AZ
}

variable "env_prefix" {}

variable "default_route_table_id" {}

