terraform {
  backend "s3" {
    bucket       = "roboshop-dev-058176128414-remote-state"
    key          = "bootstrap/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}