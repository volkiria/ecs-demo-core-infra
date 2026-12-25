locals {
  github_oidc_url = "token.actions.githubusercontent.com"
}

resource "aws_iam_openid_connect_provider" "github" {
  url = "https://${local.github_oidc_url}"
  client_id_list = [
    "sts.amazonaws.com"
  ]
}

resource "aws_iam_role" "github_role" {
  name = "github-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Action = "sts:AssumeRoleWithWebIdentity"
        Effect = "Allow"
        Sid    = "Trust"
        Principal = {
          Federated = aws_iam_openid_connect_provider.github.arn
        }
        Condition = {
          "StringLike" = {
            "${local.github_oidc_url}:aud" = ["sts.amazonaws.com"],
            "${local.github_oidc_url}:sub" = ["repo:volkiria@49993933/ecs-demo-core-infra@1511437809:*"]
          }
        }
      },
    ]
  })
  tags = merge(var.tags, {
    "Name" = "${var.environment}-github-role"
  })
}

resource "aws_iam_role_policy_attachment" "bitbucket_role_admin_access" {
  role       = aws_iam_role.github_role.name
  policy_arn = "arn:aws:iam::aws:policy/AdministratorAccess"
}
