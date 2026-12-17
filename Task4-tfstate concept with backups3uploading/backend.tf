
terraform {
  backend "s3" {
    bucket       = "hello-004117180094-us-east-1-an"
    key          = "terraform.tfstate"
    region = "us-east-1"
    
    
  }
}