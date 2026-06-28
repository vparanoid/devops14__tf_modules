variable "vm_name" {
  type = string

  validation {
    condition     = lower(var.vm_name) == var.vm_name
    error_message = "The vm_name must be entirely lowercase."
  }
}

variable "vm_count" {
  default = 1
}

variable "vm_platform" {
  default = "standard-v2"
}

variable "cpu_count" {
  default = 2
}

variable "ram_gb" {
  default = 2
}

variable "image_family_name" {
  default = "ubuntu-2404_lts"
}

variable "env" {
  default = "test"
}

variable "subnet_ids" {
  type = list(string)
}

variable "nat_requested" {
  type    = bool
  default = false
}

variable "username" {
  default = "ubuntu"
}

variable "ssh_pubkey" {
  type = string
}

variable "az" {
  type = string
}

variable "folder_id" {
  type = string
}
