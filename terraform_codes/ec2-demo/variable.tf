# region variable 

variable "aws_region_name" {
    default = "us-east-2"
  
}

# ami id which is os image id 

variable "aws_ami_id" {
    default = "ami-0bb3490d9a4868f22"
}

# size of vm 

variable "vm_size" {
    default = "t2.nano"
  
}

# key name to login into vm we gonna be lanching 

variable "login_key_name" {
    default = "ashu-datadog"
  
}

# vm name 

variable "vm_name" {
  
}

# vpc variable 
variable "vpc_existing_id" {}