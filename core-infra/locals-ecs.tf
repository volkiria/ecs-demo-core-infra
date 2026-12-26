locals {
  ecs_cluster_name = "${var.environment}-${var.ecs_cluster_base_name}"
  ecs_exec = merge(var.ecs_exec, {
    s3_buket_name              = var.ecs_exec.enable_logging_s3 && var.ecs_exec.logging == "OVERRIDE" ? aws_s3_bucket.ecs_exec_logs[0].bucket_domain_name : null
    s3_key_prefix              = var.ecs_exec.enable_logging_s3 && var.ecs_exec.logging == "OVERRIDE" ? "/" : null
    cloud_watch_log_group_name = var.ecs_exec.enable_logging_cwlogs && var.ecs_exec.logging == "OVERRIDE" ? aws_cloudwatch_log_group.ecs_exec_logs[0].name : null
    kms_key_id                 = "arn:aws:kms:${var.region}:${data.aws_caller_identity.current.account_id}:alias/${var.ecs_exec_kms_key_alias}"
  })
}
