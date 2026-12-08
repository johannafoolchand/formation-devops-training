resource "outscale_security_group" "security_group_workshop" {
  security_group_name = "johanna-devops-lab-sg"
  description         = "Restricted security group managed by Terraform"
}

resource "outscale_security_group_rule" "allow_ssh" {
  flow              = "Inbound"
  security_group_id = outscale_security_group.security_group_workshop.security_group_id
  ip_protocol       = "tcp"
  from_port_range   = 22
  to_port_range     = 22
  ip_range          = var.ssh_allowed_cidr
}

resource "outscale_security_group_rule" "allow_http" {
  count             = var.enable_web_ingress ? 1 : 0
  flow              = "Inbound"
  security_group_id = outscale_security_group.security_group_workshop.security_group_id
  ip_protocol       = "tcp"
  from_port_range   = 80
  to_port_range     = 80
  ip_range          = "0.0.0.0/0"
}

resource "outscale_security_group_rule" "allow_https" {
  count             = var.enable_web_ingress ? 1 : 0
  flow              = "Inbound"
  security_group_id = outscale_security_group.security_group_workshop.security_group_id
  ip_protocol       = "tcp"
  from_port_range   = 443
  to_port_range     = 443
  ip_range          = "0.0.0.0/0"
}
