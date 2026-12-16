variable "vpc_cidr" {
  description = "particular vpc_cidr for developer area"
  type        = string
  default     = "10.10.0.0/16"
}
variable "subnet_cidr" {
  description = "particular subnet_cidr for developer area"
  type        = string
  default     = "10.10.1.0/24"
}
variable "availability_zone" {
  description = "zone for developer area"
  type        = string
  default     = "eu-north-1a"
}
variable "environment" {
  description = "tag for dev area"
  type        = string
  default     = "dev"
}
variable "instance_type" {
  description = "EBS type"
  type        = string

}