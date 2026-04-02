provider "alicloud" {
}

resource "alicloud_vpc" "vpc" {
  ipv6_isp    = "BGP"
  description = "test"
  cidr_block  = "10.0.0.0/8"
  vpc_name    = var.name
  enable_ipv6 = true
}

data "alicloud_zones" "foo" {
  available_resource_creation = "VSwitch"
}

resource "alicloud_vswitch" "switch" {
  vswitch_name = "terraform-example"
  cidr_block   = "10.0.0.0/24"
  vpc_id      = alicloud_vpc.vpc.id
  zone_id     = data.alicloud_zones.foo.zones.0.id
  description = "Example VSwitch in the VPC"
}