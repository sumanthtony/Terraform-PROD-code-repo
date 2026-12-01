resource "aws_instance" "my_instance" {
  tags = {
    Name = "IAC-SERVER"
  }
  ami = "ami-02fffd5f990bcc920"
  instance_type = "t3.small"
  key_name = aws_key_pair.my-kp.key_name
  vpc_security_group_ids = [aws_security_group.my_sg.id]

  root_block_device {
    volume_size = 10
    volume_type = "gp3"
}

}


resource "aws_key_pair" "my-kp" {
  key_name = "terraform-kp"
  public_key = file("~/.ssh/terraform-kp.pub")
}

resource "aws_default_vpc" "my_vpc" {
  tags = {
    Name = "IAC-VPC"
  }
}

resource "aws_security_group" "my_sg" {

  name = "IAC-SG"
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

resource "aws_ec2_instance_state" "my_instance_state" {

  instance_id = aws_instance.my_instance.id
  state = "running"
}
