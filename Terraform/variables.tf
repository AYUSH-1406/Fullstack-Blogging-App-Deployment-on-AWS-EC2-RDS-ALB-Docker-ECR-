variable "region" {
  default = "ap-south-1"
}

variable "project_name" {
  default = "blogging-app"
}

variable "vpc_cidr" {
  default = "10.0.0.0/16"
}

variable "my_ip" {
  description = "Your public IP for SSH"
}

variable "key_name" {
  description = "EC2 key pair name"
}
