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
  key_name   = "${terraform.workspace}-sumanth-ec2-kp"
  public_key = file("sumanth-ec2-kp.pub")
}

#VPC - default
resource "aws_default_vpc" "default" {
}

# SECURITY GROUP

resource "aws_security_group" "mysg" {
  name        = "${terraform.workspace}-terraform-sg"
  description = "It allows all TLS inbound & outbound traffic"
  vpc_id      = aws_default_vpc.default.id # Interpolation

  tags = {
    Name = "${terraform.workspace}-terraform-sg"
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
    Name = "${terraform.workspace}-${var.ec2_instance_name}"
    Environment = var.env
  }

  ami                    = data.aws_ami.ubuntu.id
  instance_type          = var.ec2_instance_type
  key_name               = aws_key_pair.my-ec2-key.key_name
  vpc_security_group_ids = [aws_security_group.mysg.id]
  count = var.ec2_instance_count

  root_block_device {
    volume_size = var.volume_size
    volume_type = "gp3"
  }

}

resource "aws_ec2_instance_state" "my-instance-state"{
    instance_id = aws_instance.my-ec2-instance[0].id
    state = var.ec2_instance_state
}