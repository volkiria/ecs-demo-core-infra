data "aws_kms_key" "ephemeral_storage_kms_key" {
  key_id = "alias/${var.ephemeral_storage_kms_key_alias}"
}

data "aws_kms_key" "managed_storage_kms_key" {
  key_id = "alias/${var.managed_storage_kms_key_alias}"
}

data "aws_kms_key" "ecs_exec_kms_key" {
  key_id = "alias/${var.ecs_exec_kms_key_alias}"
}


