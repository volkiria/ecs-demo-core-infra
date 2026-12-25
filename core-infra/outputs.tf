output "vpc_ids" {
  value = { for vpc, config in module.vpc : vpc => config.vpc_id }
}
