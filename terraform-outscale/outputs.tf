output "public_ip" {
  description = "Public IP address assigned to the lab VM."
  value       = outscale_vm.vm_workshop.public_ip
}

output "vm_id" {
  description = "Outscale VM identifier."
  value       = outscale_vm.vm_workshop.vm_id
}
