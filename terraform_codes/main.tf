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