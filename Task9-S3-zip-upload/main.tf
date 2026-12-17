# IAM Role for Lambda
resource "aws_iam_role" "lambda_role" {
  name = "terr-s3-lambda-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Action = "sts:AssumeRole"
        Effect = "Allow"

        Principal = {
          Service = "lambda.amazonaws.com"
        }
      }
    ]
  })
}

# Lambda Function
resource "aws_lambda_function" "my_lambda" {
  function_name = "terraform-basics3-lambda"

  role = aws_iam_role.lambda_role.arn

  handler = "function1.lambda_handler"

  runtime = "python3.15"

  s3_bucket = "primebit-lambda-code-2026-004117180094-us-east-1-an"
  s3_key    = "function1.zip"

  # Compute configuration
  memory_size = 128
  timeout     = 30
}
