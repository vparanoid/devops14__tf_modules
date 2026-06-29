module "back_networks" {
  source = "../../modules/network"

  env      = var.env
  net_name = "${var.project_name}-back-net"
  parent_net_name = var.parent_net_name

  basic_net = var.network_backend

  subnets_count = var.backend_nodes_count
  # subnets_plen  = using defaults

  az        = var.az
  folder_id = var.folder_id
}

module "front_network" {
  source    = "../../modules/network"
  env       = var.env
  net_name  = "${var.project_name}-net-front"
  parent_net_name = var.parent_net_name
  basic_net = var.network_frontend
  az        = var.az
  folder_id = var.folder_id
}

module "backend_nodes" {
  source = "../../modules/compute"

  env        = var.env
  vm_count   = var.backend_nodes_count
  vm_name    = "${var.project_name}-back-vm"
  ssh_pubkey = file(var.ssh_pubkey_path)
  subnet_ids = module.back_networks.subnet_ids
  # rest is default

  az                = var.az
  folder_id         = var.folder_id
  image_family_name = var.basic_image_family
}

module "front_node" {
  source        = "../../modules/compute"
  env           = var.env
  vm_name       = "${var.project_name}-front-vm"
  ssh_pubkey    = file(var.ssh_pubkey_path)
  subnet_ids    = module.front_network.subnet_ids
  nat_requested = false

  az                = var.az
  folder_id         = var.folder_id
  image_family_name = var.basic_image_family
}
