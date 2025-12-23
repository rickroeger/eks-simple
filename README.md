# eks-simple
simple terraform configuration to create an eks cluster

- 1x VPC and Public Subnet
- 1x EKS cluster
- 1x IAM Key and Secret to access the eks cluster

## 1. Configure the AWSCLI Profile

Configure the awscli profile. You need to create accesskey and secretkey on AWS WEB Console and provide on this command
```
aws configure --profille [profile_name]
```
```
aws configure --profille mvp
```
## 2. Configure the Terraform.tfvars

Configure you terraform.ftvars as your needs: 
```
#main configuration
region      = "us-east-2"
app         = "simpleapp"
environment = "prd"
profile     = "mvp"

#network configs
cidr                = "192.168.0.0/20"
azs                 = ["us-east-2a", "us-east-2b", "us-east-2c"]
vpc_private_subnets = ["192.168.0.0/24", "192.168.1.0/24", "192.168.2.0/24"]
vpc_public_subnets  = ["192.168.3.0/24", "192.168.4.0/24", "192.168.5.0/24"]

#eks configs

eks-version                   = "1.33"
eks-node-group-instance-types = "t3.medium"
eks-node-group-blue-ami       = "ami-069c5809e5462c776"
eks-node-group-green-ami      = "ami-069c5809e5462c776"
```
## 3. Apply the Terrafor Configuration
```
tfswitch #switch to current terraform configuration
terraform plan
terraform apply
```
## 4. Access the EKS Server
Get the  iam key_secret
```
terraform output -raw iam_user_access_key_secret
```
Configure the aws cli profile
```
aws configure --profile simpleapp-prd-eks
```
Configure the new cluster kubeconfig
```
aws eks --region us-east-2 update-kubeconfig --name eks-simpleapp-prd  --profile simpleapp-prd-eks
```
