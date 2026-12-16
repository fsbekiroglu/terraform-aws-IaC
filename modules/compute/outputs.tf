output "instance_id" {
  value       = aws_instance.web.id
  description = "ID of the deployed EC2 instance"
}
output "public_ip" {
  value       = aws_instance.web.public_ip
  description = "Public IPv4 address of EC2 instace"
}
output "web_url" {
  value       = "http://${aws_instance.web.public_ip}"
  description = "HTTP URL of the Nginx web server"
}
