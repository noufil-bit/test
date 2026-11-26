variable "instance_type" {
  description = "The type of instance to create"
  default     = "t3.micro"

}
variable "subnet_id" {
  description = "The ID of the subnet to launch the instance in"
  default     = " aws_subnet.public_subnet.id"
}
variable "vpc_id" {
  description = "The ID of the VPC to create resources in"
  default     = "aws_vpc.my_vpc.id"
}
variable "vpc_security_group_ids" {
  description = "The IDs of the security groups to associate with the instance"
  default     = ["aws_security_group.my_security_group.id"]
}
variable "key_name" {
  description = "The name of the key pair to use for SSH access"
  default     = "my_key_pair"
}
variable "ingress" {
  description = "The ingress rules for the security group"
  default = [
    {
      from_port   = 22
      to_port     = 22
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    }
  ]
}
variable "ingress1" {
  description = "The ingress rules for the security group"
  default = [
    {
      from_port   = 80
      to_port     = 80
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    }
  ]
}
variable "ingress2" {
  description = "The ingress rules for the security group"
  default = [
    {
      from_port   = 443
      to_port     = 443
      protocol    = "tcp"
      cidr_blocks = ["0.0.0.0/0"]
    }
  ]
}
variable "egress" {
  description = "The egress rules for the security group"
  default = [
    {
      from_port   = 0
      to_port     = 0
      protocol    = "-1"
      cidr_blocks = ["0.0.0.0/0"]
    }
  ]
}
