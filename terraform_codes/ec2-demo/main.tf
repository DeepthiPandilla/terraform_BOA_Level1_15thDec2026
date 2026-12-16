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