variable "project_name" {
  description = "the name of the project passed from root"
  type        = string
}

variable "vpc_cidr" {
    description = "cidr_block"
    type        = string
}
variable "enable_dns_support" {
    description = "enable dns support in the vpc"
    type        = bool
    default     = true
}
variable "enable_dns_hostnames" {
    description = "enable dns hostnames in the vpc"
    type        = bool
    default     = true
}
variable "azs" {
  description = "the availability zones we can deploy into"
  type        = list(string)
}
variable "public_subnet_cidrs" {
    description = "cidr blocks for public subnet of the vpc"
    type        = list(string)
}
variable "private_subnet_cidrs" {
    description = "cidr blocks for private subnet of the vpc"
    type        = list(string)
}