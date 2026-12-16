#  calling existing s3 bucket using data source 
data "aws_s3_bucket" "selected" {
  bucket = var.ashu_bucketname # use the same bucket
  region = "ap-south-1"
}

# creating empty folder in existing bucket 

resource "aws_s3_object" "creating_folder" {
  bucket  = data.aws_s3_bucket.selected.id # calling existint bucket from data source
  region  = data.aws_s3_bucket.selected.region
  content = ""                # empty folder 
  key    = "ashutoshh-data/" # name of folder 

}

# uploading file to the folder above we mentioned 

resource "aws_s3_object" "uploading_file" {
  bucket  = data.aws_s3_bucket.selected.id # calling existint bucket from data source
  region  = data.aws_s3_bucket.selected.region
  key    = "ashutoshh-data/ashu.txt" # name of folder 
  source = "ashu.txt"
  etag = filemd5("ashu.txt") # wait for right time to understand 

}