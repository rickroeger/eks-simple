#standard information
variable "profile" {
  type = string
}
variable "region" {
  type = string
}
variable "environment" {
  type = string
}
variable "app" {
  type = string
}


#network information
variable "cidr" {
  type = string
}

variable "azs" {
  type = list(any)
}

variable "vpc_private_subnets" {
  type = list(any)
}

variable "vpc_public_subnets" {
  type = list(any)
}


#EKS configuration
variable "eks-version" {
  type = string
}

variable "eks-node-group-instance-types" {
  type = string
}

variable "eks-node-group-blue-ami" {
  type = string
}

variable "eks-node-group-green-ami" {
  type = string
}

