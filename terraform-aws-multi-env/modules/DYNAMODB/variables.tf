variable "dynamodb_table_name" {
    type = string
    default = "terraform-practice-demo-table"
}

variable "env" {
    type = string
}

variable "dynamodb_table_count" {
    type = number
}
