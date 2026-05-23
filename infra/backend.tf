terraform {
  backend "s3" {
    bucket         = "devops-drift-tfstate"
    key            = "drift-demo/terraform.tfstate"
    region         = "ap-south-1"
    dynamodb_table = "devops-drift-lock"
    encrypt        = true
  }
}
