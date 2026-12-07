resource "aws_dynamodb_table" "dynamodb" {
  name             = "dynamodb-${var.project}-${var.environment}"
  hash_key         = "PK"
  range_key        = "SK"
  billing_mode     = "PAY_PER_REQUEST"
  stream_enabled   = true
  stream_view_type = "NEW_AND_OLD_IMAGES"

  attribute {
    name = "PK"
    type = "S"
  }

  attribute {
    name = "SK"
    type = "S"
  }

  attribute {
    name = "status"
    type = "S"
  }

  attribute {
    name = "created_at"
    type = "S"
  }

  global_secondary_index {
    name            = "StatusCreatedAtIndex"
    projection_type = "ALL"

    key_schema {
      attribute_name = "status"
      key_type       = "HASH"
    }

    key_schema {
      attribute_name = "created_at"
      key_type       = "RANGE"
    }
  }

  tags = {
    Name        = "dynamodb-${var.project}-${var.environment}"
    Project     = var.project
    Environment = var.environment
  }
}