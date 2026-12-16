output "ec2_public_ip" {
  value = module.compute.public_ip
}
output "ec2_web_URL" {
    value = module.compute.web_url
}
output "ec2_instance_id" {
  value = module.compute.instance_id
}
