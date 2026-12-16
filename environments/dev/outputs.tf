output "network_vpc_id" {
  value = module.network.vpc_id
}
output "network_subnet_id" {
  value = module.network.subnet_id
}
output "security_group_id" {
  value = module.security.security_group_id
}
output "web_url" {
  value = module.compute.web_url
}
output "ec2_public_ip" {
  value = module.compute.public_ip
}