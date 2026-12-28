
locals {
  tgw_map = var.enable_site_tgw ? { "default" = { tgw_id = aws_ec2_transit_gateway.site_tgw[0].id, default = true } } : var.tgw_id != null ? { "default" = { tgw_id = var.tgw_id, default = true } } : {}
}

resource "aws_ec2_transit_gateway" "site_tgw" {
  count = var.enable_site_tgw ? 1 : 0

  description = "the transit gateway to be used for the Environment and/or Site"

  tags = merge(var.tags, {
    Name = "${var.environment}-core-tgw"
  })
}

