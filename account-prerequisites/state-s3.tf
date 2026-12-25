resource "aws_s3_bucket" "tf_state_bucket" {
  bucket = "${var.environment}-ecs-demo-tf-states-${var.region}"
  tags = merge(var.tags, {
    "Name"        = "${var.environment}-ecs-demo-tf-states-${var.region}"
    "Environment" = var.environment
  })
}