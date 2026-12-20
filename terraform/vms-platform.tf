variable "vm_image_family" {
  type    = string
  default = "ubuntu-2604-lts-oslogin"
}

variable "vm_platform_ids" {
  type = map(object({
    id : string
  }))
  default = {
    web : {
      id = "standard-v3"
    },
  }
}

variable "vm_disk" {
  type = object({
    count : number
    name_prefix : string,
    type : string,
    size : number
  })
  default = {
    count       = 3
    name_prefix = "disk"
    type        = "network-hdd"
    size        = 5
  }
}

variable "vms_name" {
  type    = list(string)
  default = ["clickhouse", "vector", "lighthouse"]
}

variable "vm_resources" {
  type = object({
    count : number
    cores : number,
    memory : number,
    core_fraction : number,
    disk_volume : number
  })
  default = {
    count         = 3
    cores         = 2
    memory        = 2
    core_fraction = 20
    disk_volume   = 10
  }
}