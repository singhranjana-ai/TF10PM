
# IAM Role for Lambda

resource "aws_iam_role" "lambda_role" {
  name = "terr-lambda-role"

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
#resource "aws_iam_role_policy_attachment" "cloudwatch" {
    #role = aws_iam_role.lambda_role.name
  #  policy_arn = "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"

#arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole

# Lambda Function

resource "aws_lambda_function" "my_lambda" {
  function_name = "terraform-basic-lambda"

  role = aws_iam_role.lambda_role.arn

  handler = "function1.lambda_handler"

  runtime = "python3.15"

  filename = "function1.zip"

  source_code_hash = filebase64sha256("function1.zip")

  # Compute configuration
  memory_size = 128
  timeout     = 900
}
