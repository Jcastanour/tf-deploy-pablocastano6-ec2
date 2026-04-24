terraform {
  backend "s3" {
    region  = "us-east-1"
    bucket  = "tfstate-pablocastano6-modulo4"
    key     = "modulo4/terraform.tfstate"
    encrypt = true
  }
}
