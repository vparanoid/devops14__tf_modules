resource "yandex_compute_instance" "vm-a" {
  name        = "${var.env}-${var.vm_name}-${count.index}"
  platform_id = var.vm_platform

  count = var.vm_count

  resources {
    cores  = var.cpu_count
    memory = var.ram_gb
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.image.id
    }
  }

  network_interface {
    subnet_id = var.subnet_ids[count.index]

    nat       = var.nat_requested
  }

  metadata = {
    ssh-keys = "${var.username}:${var.ssh_pubkey}"
  }

  labels = {
    env = "${var.env}"
  }
}
