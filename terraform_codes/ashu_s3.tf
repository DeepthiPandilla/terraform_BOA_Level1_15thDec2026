provider "aws" {

    region = "us-east-2"
  
}

# targeting aws s3 service to create bucket 

resource "aws_s3_bucket" "example" {

  bucket = "ashutoshh-terraform-bofa-15thdec2026"
}
