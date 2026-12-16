# creating ec2 vm 

resource "aws_instance" "vm1" {
    ami = var.aws_ami_id
    instance_type = var.vm_size
    key_name = var.login_key_name

    # giving vm a name 
    tags = {
      Name = var.vm_name
    }
  
}


# calling existing vpc 

data "aws_vpc" "exiting_vpc" {
  id = var.vpc_existing_id
}
# creating security group 

resource "aws_security_group" "allow_tls" {
  name        = "allow_tls-${var.vm_name}"
  description = "Allow TLS inbound traffic and all outbound traffic"
  vpc_id      = data.aws_vpc.exiting_vpc.id

  tags = {
    Name = "security-${var.vm_name}"
  }
}