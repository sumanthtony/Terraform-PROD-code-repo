# Data sources - Used to create existing resources from our servers or already created resources

#AMI

data "aws_ami" "ubuntu" {
  most_recent = true
  owners      = ["099720109477"] # it is Ubuntu canonial Image ID

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

# Creating a key-pair

#KEY-PAIR

resource "aws_key_pair" "my-ec2-key" {
  key_name   = "sumanth-ec2-kp"
  public_key = file("sumanth-ec2-kp.pub")
}

#VPC - default
resource "aws_default_vpc" "default" {
}

# SECURITY GROUP

resource "aws_security_group" "mysg" {
  name        = "terraform-sg"
  description = "It allows all TLS inbound & outbound traffic"
  vpc_id      = aws_default_vpc.default.id # Interpolation

  tags = {
    Name = "terraform-sg"
  }
}
# INGRESS (inbound rules)

resource "aws_vpc_security_group_ingress_rule" "allow_ssh" {
  security_group_id = aws_security_group.mysg.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 22
  ip_protocol       = "TCP"
  to_port           = 22
}

resource "aws_vpc_security_group_ingress_rule" "allow_http" {
  security_group_id = aws_security_group.mysg.id
  cidr_ipv4         = "0.0.0.0/0"
  from_port         = 80
  ip_protocol       = "TCP"
  to_port           = 80
}

# EGRESS (outbound rules)

resource "aws_vpc_security_group_egress_rule" "allow_all_traffic" {
  security_group_id = aws_security_group.mysg.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1"
}

# Final instance creation by interpolation (connecting all the resources)

resource "aws_instance" "my-ec2-instance" {
  tags = {
    Name = "IAC-SERVER"
  }

  ami                    = data.aws_ami.ubuntu.id
  instance_type          = "t3.small"
  key_name               = aws_key_pair.my-ec2-key.key_name
  vpc_security_group_ids = [aws_security_group.mysg.id]

  root_block_device {
    volume_size = 10
    volume_type = "gp3"
  }

}



