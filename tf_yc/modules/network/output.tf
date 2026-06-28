output "subnet_prefixes" {
  value = yandex_vpc_subnet.subnet-a[*].v4_cidr_blocks
}

output "subnet_ids" {
  value = yandex_vpc_subnet.subnet-a[*].id
}

