variable "vpc_cidr" {
  description = "CIDR block for the VPC"
  type        = string
}
variable "public_subnet_cidrs" {
  description = "List of CIDR blocks for public subnets"
  type        = list(string)
}
variable "private_subnet_cidrs" {
  description = "List of CIDR blocks for private subnets"
  type        = list(string)
}
variable "environment" {
  description = "Environment name (e.g., dev, prod)"
  type        = string
}
variable "az_count" {
  description = "Number of availability zones to use"
  type        = number
}
variable "common_tags" {
  description = "Common tags to apply to all resources"
  type        = map(string)
}
variable "project_name" {
  description = "Name of the project"
  type        = string
}