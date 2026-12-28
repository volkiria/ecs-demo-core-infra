
# The simplified KMS policy is used for the demo purposes but should be revised for the production use.
resource "aws_kms_alias" "a" {
  name          = "alias/${var.environment}-${var.ecs_cluster_base_name}-key"
  target_key_id = aws_kms_key.ecs_key.id
}

resource "aws_kms_key" "ecs_key" {
  description             = "A symmetric encryption KMS key for ECS storage encryption, session and logs encryption"
  enable_key_rotation     = true
  deletion_window_in_days = 7 # the value of 7 is set for the demo purposes. It is recommended to use 30 days for any production key.
  policy = jsonencode({
    Version = "2012-10-17"
    Id      = "key_policy"
    Statement = [
      {
        Sid    = "Enable IAM User Permissions"
        Effect = "Allow"
        Principal = {
          AWS = "arn:aws:iam::${data.aws_caller_identity.current.account_id}:root"
        },
        Action   = "kms:*"
        Resource = "*"
      },
      {
        Sid    = "Allow administration of the key"
        Effect = "Allow"
        Principal = {
          AWS = ["arn:aws:iam::${data.aws_caller_identity.current.account_id}:user/key_admin", "arn:aws:iam::${data.aws_caller_identity.current.account_id}:role/github-role"]
        },
        Action = [
          "kms:ReplicateKey",
          "kms:Create*",
          "kms:Describe*",
          "kms:Enable*",
          "kms:List*",
          "kms:Put*",
          "kms:Update*",
          "kms:Revoke*",
          "kms:Disable*",
          "kms:Get*",
          "kms:Delete*",
          "kms:ScheduleKeyDeletion",
          "kms:CancelKeyDeletion",
          "kms:TagResource",
          "kms:UntagResource",
          "kms:RotateKeyOnDemand"
        ],
        Resource = "*"
      },
      {
        Sid    = "Allow use of the key for ECS service"
        Effect = "Allow"
        Principal = {
          AWS = "arn:aws:iam::${data.aws_caller_identity.current.account_id}:role/aws-service-role/ecs.amazonaws.com/AWSServiceRoleForECS"
        },
        Action = [
          "kms:DescribeKey",
          "kms:Encrypt",
          "kms:Decrypt",
          "kms:ReEncrypt*",
          "kms:GenerateDataKey",
        ],
        Resource = "*"
      },
      {
        Sid    = "Allow use of the key for Fargate service"
        Effect = "Allow"
        Principal = {
          Service = "ecs-tasks.amazonaws.com"
        },
        Action = [
          "kms:GenerateDataKey",
          "kms:GenerateDataKeyWithoutPlaintext",
          "kms:Decrypt"
        ],
        Resource = "*"
      },
      {
        Sid    = "Allow attachment of persistent resources"
        Effect = "Allow"
        Principal = {
          AWS = "arn:aws:iam::${data.aws_caller_identity.current.account_id}:role/aws-service-role/ecs.amazonaws.com/AWSServiceRoleForECS"
        },
        Action = [
          "kms:CreateGrant",
          "kms:ListGrants",
          "kms:RevokeGrant"
        ],
        Resource = "*"
      },
      {
        Sid    = "Allow generate data key access for Fargate tasks"
        Effect = "Allow"
        Principal = {
          Service = "fargate.amazonaws.com"
        },
        Action = [
          "kms:GenerateDataKeyWithoutPlaintext",
        ],
        Resource = "*"
        Condition = {
          "StringEquals" = {
            "kms:EncryptionContext:aws:ecs:clusterAccount" = "${data.aws_caller_identity.current.account_id}",
          },
        }
      },
      {
        Sid    = "Allow grant creation permission for Fargate tasks"
        Effect = "Allow"
        Principal = {
          Service = "fargate.amazonaws.com"
        },
        Action = [
          "kms:CreateGrant",
        ],
        Resource = "*"
        Condition = {
          "StringEquals" = {
            "kms:EncryptionContext:aws:ecs:clusterAccount" = "${data.aws_caller_identity.current.account_id}",
          },
          "ForAllValues:StringEquals" = {
            "kms:GrantOperations" : "Decrypt",
          },
        }
      },
      {
        Sid    = "Allow encryption of CW Log Groups"
        Effect = "Allow"
        Principal = {
          Service = "logs.eu-west-1.amazonaws.com"
        },
        Action = [
          "kms:Encrypt*",
          "kms:Decrypt*",
          "kms:ReEncrypt*",
          "kms:GenerateDataKey*",
          "kms:Describe*"
        ],
        Resource = "*"
        Condition = {
          "ArnLike" = {
            "kms:EncryptionContext:aws:logs:arn" : "arn:aws:logs:eu-west-1:${data.aws_caller_identity.current.account_id}:log-group:*",
          },
        }
      }
    ]
  })

  tags = merge(var.tags, {
    Name = "${var.environment}-${var.ecs_cluster_base_name}-key"
  })
}
