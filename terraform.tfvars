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
