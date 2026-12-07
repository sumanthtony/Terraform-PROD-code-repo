variable "ec2_instance_name" {
    type = string
    default = "IAC-SERVER"
}

variable "ec2_instance_id" {
    type = string
    default = "ami-02fffd5f990bcc920"
}

variable "ec2_instance_type" {
    type = string
    default = "t3.small"
}

variable "ec2_instance_volume" {
    type = number
    default = 10
}

variable "ec2_instance_count" {
    type = number
}

variable "ec2_instance_state" {
    type = string
    default = "stopped"
}

variable "env" {
    type = string
}
