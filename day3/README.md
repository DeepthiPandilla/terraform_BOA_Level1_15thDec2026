# terraform_BOA_Level1_15thDec2026

## revision  using terraform vars and tf 

<img src="rev1.png">

### Deployed vm , vpc security groups and attached it 

```
ec2-user@ip-172-31-40-6 ashu_terraform_codes]$ terraform state list
data.aws_vpc.existing_vpc
aws_instance.vm1
aws_security_group.allow_tls
aws_vpc_security_group_egress_rule.allow_all_traffic_ipv4
aws_vpc_security_group_egress_rule.allow_all_traffic_ipv6
aws_vpc_security_group_ingress_rule.allow_22port_ipv4
aws_vpc_security_group_ingress_rule.allow_tls_ipv4
local_file.public_ipstore

```
### concept of Provisioners in terraform 

<img src="pro1.png">

### provisioners in terraform 

<img src="pro2.png">

### key based authentication for ssh proto

<img src="key.png">

### destroying vm to create new keypair and attach while launching 

```
terraform state list
data.aws_vpc.existing_vpc
aws_instance.vm1
aws_security_group.allow_tls
aws_vpc_security_group_egress_rule.allow_all_traffic_ipv4
aws_vpc_security_group_egress_rule.allow_all_traffic_ipv6
aws_vpc_security_group_ingress_rule.allow_22port_ipv4
aws_vpc_security_group_ingress_rule.allow_tls_ipv4
local_file.public_ipstore
[ec2-user@ip-172-31-40-6 ashu_terraform_codes]$ terraform  destroy -target aws_instance.vm1 
data.aws_vpc.existing_vpc: Reading...
data.aws_vpc.existing_vpc: Read complete after 1s [id=vpc-0fc2423d09f6affec]
aws_security_group.allow_tls: Refreshing state... [id=sg-0792c6c5316ea88e0]
aws_instance.vm1: Refreshing state... [id=i-0bc6a6d9feb590f22]


```

### deploying terraform codes using cicd + scm repo 

<img src="tfscm.png">

