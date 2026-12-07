# Private scope which doesn't change in runtime = terraform locals
# We can re-use these locals within these scoped file only

#locals {
 # ec2_key_name = var.env == "dev" ? "terraform-kp" : "terraform-kp-prod"
#}

resource "aws_instance" "my_instance" {
  tags = {
    Name = "${var.env}-${var.ec2_instance_name}"
    Environment = var.env   # To filter the resources using Tags
  }
  ami = var.ec2_instance_id
  instance_type = var.ec2_instance_type
  key_name = aws_key_pair.my-kp.key_name
  vpc_security_group_ids = [aws_security_group.my_sg.id]
  count = var.ec2_instance_count

  root_block_device {
    volume_size = var.ec2_instance_volume
    volume_type = "gp3"
}

}


resource "aws_key_pair" "my-kp" {
  key_name = "${var.env}-${terraform-kp}"
  public_key = file("~/Terraform-PROD-code-repo/terraform-advanced/terraform-kp.pub")
}

resource "aws_default_vpc" "my_vpc" {
  tags = {
    Name = "${var.env}-IAC-VPC"
  }
}

resource "aws_security_group" "my_sg" {

  name = "${var.env}-IAC-SG"
  description = "it has all traffic"
  vpc_id = aws_default_vpc.my_vpc.id
}

resource "aws_vpc_security_group_ingress_rule" "allow_http" {
  security_group_id = aws_security_group.my_sg.id
  from_port = 80
  to_port = 80
  ip_protocol = "TCP"
  cidr_ipv4 = "10.0.0.0/16"
}

resource "aws_vpc_security_group_egress_rule" "allow_all_traffic" {
  security_group_id = aws_security_group.my_sg.id
  from_port = 0
  to_port = 0
  ip_protocol = "-1"
  cidr_ipv4 = "10.0.0.0/16"
}

#resource "aws_ec2_instance_state" "my_instance_state" {

  #instance_id = aws_instance.my_instance.id
 # state = var.ec2_instance_state
#}
