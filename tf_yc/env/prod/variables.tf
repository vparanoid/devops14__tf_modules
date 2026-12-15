variable "env" {
  type    = string
  default = "PRODUCTION"
}

variable "az" {
  default = ""
}

variable "folder_id" {
  default = ""
}

variable "backend_nodes_count" {
  default = 1
}

variable "basic_image_family" {
  type = string
}

variable "project_name" {
  type = string
}

variable "network_backend" {
  type = string
}

variable "network_frontend" {
  type = string
}

variable "ssh_pubkey_path" {
  type = string
}

variable "parent_net_name" {
  type = string
}
