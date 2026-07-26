output "aws_instance_public-ip" {
    value = aws_instance.my-ec2-instance[*].public_ip
}

output "aws_instance_public-dns" {
    value = aws_instance.my-ec2-instance[*].public_dns
}