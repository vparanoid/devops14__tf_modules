
resource "yandex_vpc_subnet" "subnet-a" {
  name           = "${var.env}-${var.net_name}-subnet-${count.index}"
  count          = var.subnets_count
  network_id     = data.yandex_vpc_network.network-tf-1.id
  v4_cidr_blocks = [cidrsubnet(var.basic_net, var.subnets_add_plen, count.index)]
  labels = {
    env = "${var.env}"
  }
}


