resource "aws_s3_bucket" "ecs_exec_logs" {
  # checkov:skip=CKV_AWS_144: The demo bucket does not require cross-region replication
  # checkov:skip=CKV2_AWS_62: The demo bucket does not require notifications to be sent out
  # checkov:skip=CKV_AWS_21: The demo bucket does not require versioning to be enabled
  # checkov:skip=CKV_AWS_18: The demo bucket does not require access logging to be enabled
  count  = var.ecs_exec.enable_logging_s3 && var.ecs_exec.logging == "OVERRIDE" ? 1 : 0
  bucket = "${local.ecs_cluster_name}-exec-logs-${var.region}"

  tags = merge(var.tags, {
    Name = "${local.ecs_cluster_name}-exec-logs-${var.region}"
  })
}

resource "aws_s3_bucket_server_side_encryption_configuration" "ecs_exec_logs" {
  count = var.ecs_exec.enable_logging_s3 && var.ecs_exec.logging == "OVERRIDE" ? 1 : 0

  bucket = aws_s3_bucket.ecs_exec_logs[0].bucket
  rule {
    apply_server_side_encryption_by_default {
      kms_master_key_id = data.aws_kms_key.ecs_exec_kms_key.arn
      sse_algorithm     = "aws:kms"
    }
  }
}

resource "aws_s3_bucket_public_access_block" "ecs_exec_logs" {
  count = var.ecs_exec.enable_logging_s3 && var.ecs_exec.logging == "OVERRIDE" ? 1 : 0

  bucket              = aws_s3_bucket.ecs_exec_logs[0].bucket
  block_public_acls   = true
  block_public_policy = true
}

resource "aws_s3_bucket_lifecycle_configuration" "ecs_exec_logs-config" {
  count = var.ecs_exec.enable_logging_s3 && var.ecs_exec.logging == "OVERRIDE" ? 1 : 0

  bucket = aws_s3_bucket.ecs_exec_logs[0].bucket
  rule {
    id     = "Expire logs"
    status = "Enabled"

    expiration {
      days = 1
    }
  }
}

resource "aws_cloudwatch_log_group" "ecs_exec_logs" {
  count = var.ecs_exec.enable_logging_cwlogs && var.ecs_exec.logging == "OVERRIDE" ? 1 : 0

  name              = "${local.ecs_cluster_name}-exec-logs-${var.region}"
  log_group_class   = "STANDARD"
  retention_in_days = 1
  kms_key_id        = var.ecs_exec.kms_key_id

  tags = merge(var.tags, {
    Name = "${local.ecs_cluster_name}-exec-logs-${var.region}"
  })
}
