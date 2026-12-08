variable "access_key" {
  description = "Outscale access key. Prefer TF_VAR_access_key or the provider environment."
  type        = string
  sensitive   = true
}

variable "secret_key" {
  description = "Outscale secret key. Prefer TF_VAR_secret_key or the provider environment."
  type        = string
  sensitive   = true
}

variable "region" {
  description = "Outscale region hosting the resources."
  type        = string
  default     = "us-east-2"
}

variable "image_id" {
  description = "A valid image ID available in the selected Outscale region."
  type        = string
}

variable "vm_type" {
  description = "Outscale VM type compatible with the selected image."
  type        = string
  default     = "tinav7.c2r2p3"
}

variable "keypair_name" {
  description = "Name of an SSH key pair already registered in Outscale."
  type        = string
}

variable "ssh_allowed_cidr" {
  description = "Single trusted public IP/CIDR allowed to connect over SSH, e.g. 203.0.113.10/32."
  type        = string

  validation {
    condition     = can(cidrnetmask(var.ssh_allowed_cidr)) && var.ssh_allowed_cidr != "0.0.0.0/0"
    error_message = "Provide a valid, restricted CIDR. Public SSH access (0.0.0.0/0) is forbidden."
  }
}

variable "enable_web_ingress" {
  description = "Whether to expose HTTP and HTTPS to the internet."
  type        = bool
  default     = false
}
