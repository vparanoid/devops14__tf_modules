output "internal_ip_addresses" {
  value = yandex_compute_instance.vm-a[*].network_interface.0.ip_address
}

output "external_ip_addresses" {
  value = yandex_compute_instance.vm-a[*].network_interface.0.nat_ip_address
}
