
# using data source to call existing resources 

data "aws_s3_bucket" "call_existing_bucket" {
    bucket = "ashutoshh-tf-test-bucket"
    region = "ap-south-1"
  
}

# creating folder inside my bucket 

resource "aws_s3_object" "example_obj_create" {
    bucket = data.aws_s3_bucket.call_existing_bucket.id
    key = "ashu_data/" # the trailing slash make it appear as a folder
    content = "" # empty object
    region = "ap-south-1"
  
}

# write code to upload a file  ashu.txt to above folder we created 


resource "aws_s3_object" "upload" {
  bucket = data.aws_s3_bucket.call_existing_bucket.id
  key    = "ashu_data/ashu.txt"
  source = "ashu.txt"

  # The filemd5() function is available in Terraform 0.11.12 and later
  # For Terraform 0.11.11 and earlier, use the md5() function and the file() function:
  # etag = "${md5(file("path/to/file"))}"
  etag = filemd5("ashu.txt")
  region = "ap-south-1"
}
