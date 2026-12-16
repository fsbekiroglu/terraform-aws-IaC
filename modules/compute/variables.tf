variable "subnet_id" {
  type        = string
  description = "ID of subnet where the EC2 instance will be deployed"
}
variable "security_group_id" {
  type        = string
  description = "ID of security group associated with the EC2 instance"
}
variable "environment" {
  type        = string
  description = "Deployment environment used for resource naming and identification"
}
variable "instance_type" {
  type        = string
  description = "EC2 instance type that determines the compute capacity"
}