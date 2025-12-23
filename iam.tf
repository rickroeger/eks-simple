#the IAM custom policy configuration

resource "aws_iam_role" "eks_admin_role" {
  name = format("role-%s-%s-eks", var.app, var.environment)
  path = "/"

  tags = {
    Terraform   = "true"
    Environment = var.environment
    APP         = var.app
  }

  assume_role_policy = data.aws_iam_policy_document.instance_assume_role.json
}

data "aws_iam_policy_document" "instance_assume_role" {
  version = "2012-10-17"

  statement {
    sid    = ""
    effect = "Allow"
    actions = [
      "sts:AssumeRole"
    ]

    principals {
      type        = "Service"
      identifiers = ["ec2.amazonaws.com"]
    }
  }
}

resource "aws_iam_policy" "custom_policy" {
  name = format("pol-%s-%s", var.app, var.environment)
  path = "/"

  # Terraform's "jsonencode" function converts a
  # Terraform expression result to valid JSON syntax.
  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = [
          "eks:*"
        ]
        Effect   = "Allow"
        Resource = "*"
      }
    ]
  })
}


resource "aws_iam_role_policy_attachment" "eks_admin_role_attach" {
  role       = aws_iam_role.eks_admin_role.name
  policy_arn = aws_iam_policy.custom_policy.arn
}




################################################################################
# Supporting resources
################################################################################

module "iam_user1" {
  source = "terraform-aws-modules/iam/aws//modules/iam-user"

  name                 = "eks-admin-${var.app}-user"
  create_login_profile = false
  create_access_key    = true
  create_inline_policy = true
  inline_policy_permissions = {
    ESKDescribe = {
      effect = "Allow"
      actions = [
        "eks:Describe*"
      ]
      resources = [module.eks.cluster_arn]
    }
  }
}
