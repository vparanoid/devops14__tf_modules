variable "net_name" {
  type = string
  validation {
    condition     = lower(var.net_name) == var.net_name
    error_message = "The net_name must be entirely lowercase."
  }
}

variable "parent_net_name" {
  type = string
}

variable "basic_net" {
  default = "10.16.0.0/16"
}

variable "env" {
  default = "test"
}

variable "subnets_count" {
  default = 1
}

variable "subnets_add_plen" {
  default = 4
  description = "Default subnets' additional prefix length"
}

variable "az" {
  default = "ru-central1-d"
}

variable "folder_id" {
  type = string
}