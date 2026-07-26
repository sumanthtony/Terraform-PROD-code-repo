resource "aws_dynamodb_table" "my-dynamodb-table" {
    count = var.dynamodb_table_count
    name = "${var.env}-${var.dynamodb_table_name}-${count.index + 1}"
    billing_mode = "PAY_PER_REQUEST"
    hash_key = "lockID"

    attribute {
        name = "lockID"
        type = "S"
    }

    tags = {
        Environment = var.env
    }
}