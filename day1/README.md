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

## Intro to HCL -- starting with keywords 

<img src="hcl1.png">


### terraform connect to aws

<img src="hcl2.png">

### checking aws connection from terraform machine 

```
aws  s3  ls 
2026-04-27 13:28:42 ashutoshh-tf-test-bucket
2024-06-18 10:32:50 delvex-software-center
[ec2-user@ip-172-31-40-6 ashu_terraform_codes]$ 

```

### aws service for terraform -- understanding 


<img src="aws1.png">


### terraform docs to find aws s3 resource section 

<img src="aws2.png">

### understanding terraform commands 

<img src="aws3.png">


### terraform Plan 

```
terraform  plan 

Terraform used the selected providers to generate the following execution plan. Resource actions are indicated with the following
symbols:
  + create

Terraform will perform the following actions:

  # aws_s3_bucket.example will be created
  + resource "aws_s3_bucket" "example" {
      + acceleration_status         = (known after apply)
      + acl                         = (known after apply)
      + arn                         = (known after apply)
      + bucket                      = "ashutoshh-terraform-bofa-15thdec2026"
      + bucket_domain_name          = (known after apply)
      + bucket_namespace            = (known after apply)
      + bucket_prefix               = (known after apply)
      + bucket_region               = (known after apply)
      + bucket_regional_domain_name = (known after apply)
      + force_destroy               = false
      + hosted_zone_id              = (known after apply)
      + id                          = (known after apply)
      + object_lock_enabled         = (known after apply)
      + policy                      = (known after apply)
      + region                      = "us-east-2"
      + request_payer               = (known after apply)
      + tags_all                    = (known after apply)
      + website_domain              = (known after apply)
      + website_endpoint            = (known after apply)

      + cors_rule (known after apply)

      + grant (known after apply)

      + lifecycle_rule (known after apply)

      + logging (known after apply)

      + object_lock_configuration (known after apply)

      + replication_configuration (known after apply)

      + server_side_encryption_configuration (known after apply)

      + versioning (known after apply)

      + website (known after apply)
    }

Plan: 1 to add, 0 to change, 0 to destroy.

─────────────────────────────────────────────────────────────

```
