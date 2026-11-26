output "sg_id" {
  value = aws_security_group.my_security_group.id
}
output "sg_name" {
  value = aws_security_group.my_security_group.name
}
output "sg_vpc_id" {
  value = aws_security_group.my_security_group.vpc_id
}
output "sg_ingress" {
  value = aws_security_group.my_security_group.ingress
}
output "sg_egress" {
  value = aws_security_group.my_security_group.egress
}