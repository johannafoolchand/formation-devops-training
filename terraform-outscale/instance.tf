resource "outscale_vm" "vm_workshop" {
  image_id           = var.image_id
  vm_type            = var.vm_type
  keypair_name       = var.keypair_name
  security_group_ids = [outscale_security_group.security_group_workshop.security_group_id]

  tags {
    key   = "Name"
    value = "johanna-devops-lab"
  }

  tags {
    key   = "ManagedBy"
    value = "Terraform"
  }
}
