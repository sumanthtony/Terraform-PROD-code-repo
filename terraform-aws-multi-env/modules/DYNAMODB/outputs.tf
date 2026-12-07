output "dynamodb_table_id" {
  description = "The name/ID of the DynamoDB table"
  value       = aws_dynamodb_table.my_dynamodb.id
}

output "dynamodb_table_arn" {
  description = "The ARN of the DynamoDB table"
  value       = aws_dynamodb_table.my_dynamodb.arn
}