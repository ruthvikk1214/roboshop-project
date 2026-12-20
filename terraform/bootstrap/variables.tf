variable "aws_region" {
  type        = string
  description = "The AWS region to deploy resources in."
  default     = "us-east-1"
}
variable "project_name" {
  type        = string
  description = "The name of the project."
  default     = "roboshop"
}
variable "environment" {
  type        = string
  description = "The environment for the deployment (e.g., dev, staging, prod)."
  default     = "dev"
}
variable "common_tags" {
  type        = map(string)
  description = "A map of common tags to apply to all resources."
  default = {
    Project     = "roboshop"
    Environment = "dev"
  }
}