variable "vpc_cidr" { 
  type = string
  }

variable "vpc_name" {
  description = "vpc_region1"
  type        = string
}

variable "subnet_cidr" {
  type = string
}

variable "subnet_name" {
  type = string
}

variable "ami" {
  type = string
}

variable "subnet_id" {
  type = string
}
variable "ec2_name" {
  type = string
}


variable "instance_type" {
    type = string
}