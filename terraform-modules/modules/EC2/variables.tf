variable "ec2_instance_name" {
    type = string
    default = "IAC-SERVER"
}

variable "ec2_instance_type" {
    type = string
    default = "t3.micro"
}

variable "volume_size" {
    type = number
    default = 10
}

variable "ec2_instance_state" {
    type = string
    default = "running"
}

variable "ec2_instance_count" {
    type = number
}

variable "env" {
    type = string
}