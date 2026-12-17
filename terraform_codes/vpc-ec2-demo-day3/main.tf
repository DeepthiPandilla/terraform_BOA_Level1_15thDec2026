# RSA key of size 4096 bits
resource "tls_private_key" "rsa-4096-example" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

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
data "aws_vpc" "existing_vpc" {
  id = var.vpc_existing_id
}
# creating security group 

resource "aws_security_group" "allow_tls" {
  name        = "allow_tls-${var.vm_name}"
  description = "Allow TLS inbound traffic and all outbound traffic"
  vpc_id      = data.aws_vpc.existing_vpc.id

  tags = {
    Name = "security-${var.vm_name}"
  }
}

# adding ingress rule to security group we created above 

resource "aws_vpc_security_group_ingress_rule" "allow_tls_ipv4" {
  security_group_id = aws_security_group.allow_tls.id
  cidr_ipv4         = "0.0.0.0/0" # allow from everywhere 
  from_port         = 80
  ip_protocol       = "tcp"
  to_port           = 80
}
# allow 22 port 

resource "aws_vpc_security_group_ingress_rule" "allow_22port_ipv4" {
  security_group_id = aws_security_group.allow_tls.id
  cidr_ipv4         = "0.0.0.0/0" # allow from everywhere 
  from_port         = 22
  ip_protocol       = "tcp"
  to_port           = 22
}

# allow all outgoing connection for ipv4 

resource "aws_vpc_security_group_egress_rule" "allow_all_traffic_ipv4" {
  security_group_id = aws_security_group.allow_tls.id
  cidr_ipv4         = "0.0.0.0/0"
  ip_protocol       = "-1" # semantically equivalent to all ports
}
# allow all outgoing for ipv6 destinations 

resource "aws_vpc_security_group_egress_rule" "allow_all_traffic_ipv6" {
  security_group_id = aws_security_group.allow_tls.id
  cidr_ipv6         = "::/0"
  ip_protocol       = "-1" # semantically equivalent to all ports
}