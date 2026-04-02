output "vpc_id" {
  value       = alicloud_vpc.vpc.id
  description = "ID of the created VPC"
}

output "vswitch_id" {
  value       = alicloud_vswitch.switch.id
  description = "ID of the created VSwitch"
}

output "security_group_id" {
  value       = alicloud_security_group.security_group.id
  description = "ID of the created security group"
}
