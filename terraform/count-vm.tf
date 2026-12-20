resource "yandex_compute_instance" "web" {
  count = var.vm_resources.count

  name                      = "${var.vms_name[count.index]}" #Имя ВМ в облачной консоли
  hostname                  = "${var.vms_name[count.index]}" #формирует FDQN имя хоста, без hostname будет сгенрировано случаное имя.
  platform_id               = var.vm_platform_ids.web.id
  zone                      = var.zones.ru-central1-a
  allow_stopping_for_update = true

  resources {
    cores         = var.vm_resources.cores
    memory        = var.vm_resources.memory
    core_fraction = var.vm_resources.core_fraction
  }

  boot_disk {
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.image_id
      type     = var.vm_disk.type
      size     = var.vm_resources.disk_volume
    }
  }

  scheduling_policy {
    preemptible = true
  }

  network_interface {
    subnet_id          = yandex_vpc_subnet.develop.id
    nat                = true
  }

  metadata = {
    serial-port-enable = local.metadata.serial_port_enable
    ssh-keys           = "${local.metadata.ssh_user}:${local.metadata.ssh_key}"
  }
}