resource "yandex_vpc_network" "develop" {
  name = var.vpc.develop.name
}

resource "yandex_vpc_subnet" "develop" {
  name           = var.vpc.develop.name
  zone           = var.zones.ru-central1-a
  network_id     = yandex_vpc_network.develop.id
  v4_cidr_blocks = var.vpc.develop.cidr
}

data "yandex_compute_image" "ubuntu" {
  family = var.vm_image_family
}