variable "vpc_cidr_block" {
  description = "particular vpc_cidr for areas"
  type        = string
}
variable "subnet_cidr_block" {
  description = "particular subnet_cidr for areas"
  type        = string
}
variable "availability_zone" {
  description = "defining the zone "
  type        = string
}
variable "environment" {
  description = "tags for particular areas"
  type        = string
}