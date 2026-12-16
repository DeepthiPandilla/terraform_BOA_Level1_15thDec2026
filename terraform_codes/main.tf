# targeting aws s3 service to create bucket 

resource "aws_s3_bucket" "example" {

  bucket = "ashutoshh-terraform-bofa-15thdec2026"
  # this bucket will be created -- use your own uniq name of bucket 
}

# creating folder inside my bucket 

resource "aws_s3_object" "example_obj_create" {
    bucket = aws_s3_bucket.example.id
    key = "ashu_data/" # the trailing slash make it appear as a folder
    content = "" # empty object
  
}

# write code to upload a file  ashu.txt to above folder we created 


resource "aws_s3_object" "upload" {
  bucket = aws_s3_bucket.example.id
  key    = "   ashu_data/ashu.txt"
  source = "ashu.txt"

  # The filemd5() function is available in Terraform 0.11.12 and later
  # For Terraform 0.11.11 and earlier, use the md5() function and the file() function:
  # etag = "${md5(file("path/to/file"))}"
  etag = filemd5("ashu.txt")
}
