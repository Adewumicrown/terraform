variable "project_name" {
  description = "the name of the project"
  type        = string
  default     = "taskapp_vic"
}

variable "azs" {
  description = "the availability zones we can deploy into"
  type        = list(string)
  default     = ["eu-west-1a", "eu-west-1b"]
}

variable "aws_region" {
  description = "the region we want to deploy into"
  type        = string
  default     = "eu-west-1"
}
variable "public_subnet_cidrs" {
  description = "cidr blocks for public subnet of the vpc"
  type        = list(string)
  default     = ["10.0.1.0/24", "10.0.3.0/24"]
}
variable "private_subnet_cidrs" {
  description = "cidr blocks for private subnet of the vpc"
  type        = list(string)
  default     = ["10.0.2.0/24", "10.0.4.0/24"]
}
variable "vpc_cidr" {
  description = "cidr_block"
  type        = string
  default     = "10.0.0.0/16"
}