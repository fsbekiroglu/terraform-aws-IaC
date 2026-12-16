output "security_group_id" {
  value      = aws_security_group.sg.id
  depends_on = [aws_vpc_security_group_egress_rule.egress]
}
