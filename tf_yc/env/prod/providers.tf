terraform {
  required_providers {
    yandex = {
      source  = "yandex-cloud/yandex"
      version = ">= 0.209"
    }
  }
  required_version = ">= 0.13"
}

provider "yandex" {
  zone      = var.az
  folder_id = var.folder_id
}
