locals {
  metadata = {
    serial_port_enable = 1
    ssh_user           = "ubuntu"
    ssh_key            = file("~/.ssh/id_ed25519.pub")
  }
}