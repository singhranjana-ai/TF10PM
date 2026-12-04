terraform {
  backend "s3" {
    bucket       = "aa-004117180094-us-east-1-an"
    key          = "backup/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}
