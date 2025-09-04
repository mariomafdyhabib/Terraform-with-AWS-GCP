resource "aws_s3_bucket" "tf_state" {
  bucket = "my-arch2-terraform-state"
  acl    = "private"

#   versioning {
#     enabled = true
#   }

  server_side_encryption_configuration {
    rule {
      apply_server_side_encryption_by_default {
        sse_algorithm = "AES256"
      }
    }
  }

  tags = {
    Name = "terraform-state-arch2"
  }
}

resource "aws_dynamodb_table" "tf_lock" {
  name         = "terraform-locks-arch2"
  billing_mode = "PAY_PER_REQUEST"
  hash_key     = "LockID"

  attribute {
    name = "LockID"
    type = "S"
  }

  tags = {
    Name = "terraform-locks-arch2"
  }
}
