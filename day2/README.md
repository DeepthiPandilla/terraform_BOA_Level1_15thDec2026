# terraform_BOA_Level1_15thDec2026

### Revision 

<img src="rev1.png">

### backup day1 code 

```
ec2-user@ip-172-31-40-6 ashu_terraform_codes]$ ls
ashu.txt  existing_s3.tf  main.tf.backup  output.tf.backup  provider.tf  terraform.tfstate  terraform.tfstate.backup
[ec2-user@ip-172-31-40-6 ashu_terraform_codes]$ 
[ec2-user@ip-172-31-40-6 ashu_terraform_codes]$ 
[ec2-user@ip-172-31-40-6 ashu_terraform_codes]$ 
[ec2-user@ip-172-31-40-6 ashu_terraform_codes]$ mkdir  day1-backup
[ec2-user@ip-172-31-40-6 ashu_terraform_codes]$ ls
ashu.txt  day1-backup  existing_s3.tf  main.tf.backup  output.tf.backup  provider.tf  terraform.tfstate  terraform.tfstate.backup
[ec2-user@ip-172-31-40-6 ashu_terraform_codes]$ mv  *.tf  day1-backup/
[ec2-user@ip-172-31-40-6 ashu_terraform_codes]$ mv  *.backup  day1-backup/
[ec2-user@ip-172-31-40-6 ashu_terraform_codes]$ 


```

### terraform fmt 

```
terraform  fmt 
main.tf
[ec2-user@ip-172-31-40-6 ashu_terraform_codes]$ terraform  fmt 
main.tf
[ec2-user@ip-172-31-40-6 ashu_terraform_codes]$ terraform  fmt 
main.tf
providers.tf
[ec2-user@ip-172-31-40-6 ashu_terraform_codes]$ 

```

### terraform apply 

```
   70  history 
[ec2-user@ip-172-31-40-6 ashu_terraform_codes]$ terraform apply  --auto-approve  
data.aws_s3_bucket.selected: Reading...
data.aws_s3_bucket.selected: Read complete after 1s [id=ashutoshh-tf-test-bucket]

Terraform used the selected providers to generate the following execution plan. Resource actions are indicated with
the following symbols:
  + create

```

### terraform state understanding 

<img src="state1.png">

### checking terraform state details 

```
 82  terraform  state list
   83  terraform  state show aws_s3_object.creating_folder 
   84  terraform  state show aws_s3_object.uploading_file
```

### target particular resources 

```
 terraform  state list
   89  terraform destroy  -target aws_s3_object.uploading_file 
   90  terraform  state list
   91  history 
   92  terraform plan 
   93  terraform apply   -target aws_s3_object.uploading_file 
   94  history 
```

### variable concept in HCL 

<img src="var1.png">

### creating new structure for ec2 / vm service 

```
touch  variables.tf  outputs.tf   providers.tf   main.tf
```

### updating variable without default section and plan gonna ask values

```
terraform  plan 
var.vm_name
  Enter a value: ashutoshh-vm1

aws_instance.vm1: Refreshing state... [id=i-0bc7673fdc9466

```