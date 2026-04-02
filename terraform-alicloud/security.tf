resource "alicloud_security_group" "security_group" {
  security_group_name = "new-group"
  vpc_id              = alicloud_vpc.vpc.id
  security_group_type = "normal"
  description         = "Example security group for the Terraform project"
}

resource "alicloud_security_group_rule" "ssh_ingress" {
  type              = "ingress"
  ip_protocol       = "tcp"
  nic_type          = "intranet"
  policy            = "accept"
  port_range        = "22/22"
  priority          = 1
  cidr_ip           = "0.0.0.0/0"
  security_group_id = alicloud_security_group.security_group.id
}

resource "alicloud_security_group_rule" "all_egress" {
  type              = "egress"
  ip_protocol       = "all"
  nic_type          = "intranet"
  policy            = "accept"
  port_range        = "-1/-1"
  priority          = 1
  cidr_ip           = "0.0.0.0/0"
  security_group_id = alicloud_security_group.security_group.id
}
