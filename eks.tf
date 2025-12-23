
#ref https://github.com/terraform-aws-modules/terraform-aws-eks/tree/master/examples/eks-managed-node-group
module "eks" {
  source  = "terraform-aws-modules/eks/aws"
  version = "~> 21.0"

  name               = format("eks-%s-%s", var.app, var.environment)
  kubernetes_version = var.eks-version

  endpoint_public_access = true

  # EKS Addons
  addons = {
    coredns = {}
    eks-pod-identity-agent = {
      before_compute = true
    }
    kube-proxy = {}
    vpc-cni = {
      before_compute = true
    }
  }

  vpc_id     = module.vpc.vpc_id
  subnet_ids = module.vpc.private_subnets

  eks_managed_node_groups = {
    eks_nodegroup_green = {
      kubernetes_version = "1.33"
      # Starting on 1.30, AL2023 is the default AMI type for EKS managed node groups
      instance_types = [var.eks-node-group-instance-types]
      ami_type       = "AL2023_x86_64_STANDARD"

      min_size = 1
      max_size = 5
      # This value is ignored after the initial creation
      # https://github.com/bryantbiggs/eks-desired-size-hack
      desired_size = 1

      # This is not required - demonstrates how to pass additional configuration to nodeadm
      # Ref https://awslabs.github.io/amazon-eks-ami/nodeadm/doc/api/
      cloudinit_pre_nodeadm = [
        {
          content_type = "application/node.eks.aws"
          content      = <<-EOT
            ---
            apiVersion: node.eks.aws/v1alpha1
            kind: NodeConfig
            spec:
              kubelet:
                config:
                  shutdownGracePeriod: 30s
          EOT
        }
      ]
    },
    eks_nodegroup_red = {
      kubernetes_version = "1.33"
      # Starting on 1.30, AL2023 is the default AMI type for EKS managed node groups
      instance_types = [var.eks-node-group-instance-types]
      ami_type       = "AL2023_x86_64_STANDARD"

      min_size = 1
      max_size = 5
      # This value is ignored after the initial creation
      # https://github.com/bryantbiggs/eks-desired-size-hack
      desired_size = 1

      # This is not required - demonstrates how to pass additional configuration to nodeadm
      # Ref https://awslabs.github.io/amazon-eks-ami/nodeadm/doc/api/
    }
  }
  access_entries = {
    # One access entry with a policy associated
    Role = {
      principal_arn = aws_iam_role.eks_admin_role.arn
      policy_associations = {
        EksAdmin = {
          policy_arn = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSAdminPolicy"
          access_scope = {
            namespaces = ["*"]
            type       = "namespace"
          },
        },
        ClusterAdmin = {
          policy_arn = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSClusterAdminPolicy"
          access_scope = {
            type = "cluster"
          }
        }
      }
    },
    User = {
      principal_arn = module.iam_user1.arn

      policy_associations = {
        EksAdmin = {
          policy_arn = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSAdminPolicy"
          access_scope = {
            namespaces = ["*"]
            type       = "namespace"
          }
        },
        ClusterAdmin = {
          policy_arn = "arn:aws:eks::aws:cluster-access-policy/AmazonEKSClusterAdminPolicy"
          access_scope = {
            type = "cluster"
          }
        }
      }
    }
  }
}
