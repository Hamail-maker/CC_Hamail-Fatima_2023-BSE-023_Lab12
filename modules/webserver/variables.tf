variable "public_key" {
  description = "Public SSH key"
  type        = string
}


variable "ami_id" {
  description = "AMI ID to launch EC2"
  type        = string
}

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
}

variable "subnet_id" {
  description = "Subnet ID to launch EC2"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID for EC2"
  type        = string
}

variable "script_path" {
  description = "Path to user-data script"
  type        = string
}

variable "env_prefix" {
  description = "Environment prefix for naming resources"
  type        = string
}

variable "instance_suffix" {
  description = "Suffix for EC2 name"
  type        = string
}

variable "availability_zone" {
  description = "Availability Zone for EC2"
  type        = string
}
variable "my_ip" {
  description = "Your current public IP for allowing access to HTTPS"
  type        = string
}
variable "key_name" {
  description = "SSH key pair name"
  type        = string
}
