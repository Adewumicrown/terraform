variable "project_name" {
    description = "the name of the project passed from root"
    default     = "taskapp_vic"
}

variable "azs" {
    description = "the availability zones we can deploy into"
    type        = list(string)
}

variable "aws_region" {
    description = "the region we want to deploy into"
    type        = string
}