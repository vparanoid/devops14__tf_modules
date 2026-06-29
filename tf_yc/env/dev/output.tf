output "internal_ip_addresses" {
  value = module.backend_nodes.internal_ip_addresses
}

output "external_ip_addresses" {
  value = module.front_node.external_ip_addresses
}
