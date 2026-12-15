# terraform_BOA_Level1_15thDec2026

### Understanding traditional infra provisioning problems 

<img src="prob1.png">

### understanding problem with scripting  like Idempotency 

<img src="prob2.png">

### the new way of provisioning infra using IAC 

<img src="iac1.png">

## Intro to terraform IAC 

<img src="iac2.png">

### running commands to test vscode terminal 

```
[ec2-user@ip-172-31-40-6 ~]$ whoami
ec2-user
[ec2-user@ip-172-31-40-6 ~]$ terraform   version 
Terraform v1.17.3
on linux_amd64

[ec2-user@ip-172-31-40-6 ~]$ aws --version 
aws-cli/2.38.0 Python/3.9.25 Linux/6.18.65-133.194.amzn2023.x86_64 source/x86_64.amzn.2023

[ec2-user@ip-172-31-40-6 ~]$ 
[ec2-user@ip-172-31-40-6 ~]$ git --version 
git version 2.50.1
[ec2-user@ip-172-31-40-6 ~]$ 


===> creating directory 

[ec2-user@ip-172-31-40-6 ~]$ mkdir  ashu_terraform_codes


[ec2-user@ip-172-31-40-6 ~]$ ls
ashu_terraform_codes
[ec2-user@ip-172-31-40-6 ~]$ 



```

### running hello world terraform code steps 

```
[ec2-user@ip-172-31-40-6 ashu_terraform_codes]$ terraform   init 
Initializing the backend...

Initializing provider plugins...

Terraform has been successfully initialized!

You may now begin working with Terraform. Try running "terraform plan" to see
any changes that are required for your infrastructure. All Terraform commands
should now work.

If you ever set or change modules or backend configuration for Terraform,
rerun this command to reinitialize your working directory. If you forget, other
commands will detect it and remind you to do so if necessary.


[ec2-user@ip-172-31-40-6 ashu_terraform_codes]$ terraform  apply 

Changes to Outputs:
  + name = "Hello from terraform !"

You can apply this plan to save these new output values to the Terraform state, without changing any real infrastructure.

Do you want to perform these actions?
  Terraform will perform the actions described above.
  Only 'yes' will be accepted to approve.

  Enter a value: yes


Apply complete! Resources: 0 added, 0 changed, 0 destroyed.

Outputs:

name = "Hello from terraform !"
[ec2-user@ip-172-31-40-6 ashu_terraform_codes]$ 

```