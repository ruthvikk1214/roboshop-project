output "vpc_id" {
  description = "ID of the VPC"
  value       = aws_vpc.Roboshop.id
}
output "public_subnet_ids" {
  description = "IDs of the public subnets"
  value       = aws_subnet.public[*].id
}
output "private_subnet_ids" {
  description = "IDs of the private subnets"
  value       = aws_subnet.private[*].id
}
output "vpc_cidr" {
  description = "CIDR block of the VPC"
  value       = aws_vpc.Roboshop.cidr_block
}
output "availability_zones" {
  description = "List of availability zones used in the VPC"
  value       = aws_subnet.public[*].availability_zone
}