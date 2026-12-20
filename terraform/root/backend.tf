terraform {
  backend "s3" {
    bucket       = "roboshop-dev-058176128414-remote-state"
    key          = "roboshop/dev/terraform.tfstate"
    region       = "us-east-1"
    encrypt      = true
    use_lockfile = true
  }
}