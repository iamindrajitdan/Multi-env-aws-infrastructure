# DynamoDB table with pay-per-request billing
resource "aws_dynamodb_table" "example" {
  name           = "${var.env}-dynamodb-table"
  billing_mode   = "PAY_PER_REQUEST"  # No provisioned capacity needed
  hash_key       = "id"

  attribute {
    name = "id"
    type = "S"  # String type primary key
  }

  tags = {
    Name        = "${var.env}-dynamodb-table"
    Environment = var.env
  }
}
