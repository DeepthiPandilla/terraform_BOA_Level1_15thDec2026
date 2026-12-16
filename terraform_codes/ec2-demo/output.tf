# vm public ip 

output "public_ip_vm" {
  value = aws_instance.vm1.public_ip
}

# storing public to  a text file 
resource "local_file" "public_ipstore" {
  content  = aws_instance.vm1.public_ip
  filename = "${path.module}/ashu_vm_ip.txt"
}


# storing public to  a text file 
resource "local_file" "public_ipstore1" {
  content  = "this aws dynamic var aws_instance.vm1.public_ip gives ${aws_instance.vm1.public_ip}"
  filename = "${path.module}/ashu_vm_ip.txt"
}

# Vm current state 

output "vm_state_info" {
    value = aws_instance.vm1.instance_state
  
}