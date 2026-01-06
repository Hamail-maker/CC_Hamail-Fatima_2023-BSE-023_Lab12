variable "vpc_cidr_block" {}
variable "subnet_cidr_block" {}
variable "availability_zone" {}
variable "env_prefix" {}
variable "instance_type" {}
variable "public_key" {
  description = "Path to public SSH key file"
  type        = string
  default     = "~/.ssh/terraform-key.pub"
}



variable "private_key" {}
