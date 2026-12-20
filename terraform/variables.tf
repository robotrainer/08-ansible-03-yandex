###cloud vars
variable "cloud_id" {
  type        = string
  description = "https://cloud.yandex.ru/docs/resource-manager/operations/cloud/get-id"
}

variable "folder_id" {
  type        = string
  description = "https://cloud.yandex.ru/docs/resource-manager/operations/folder/get-id"
}

variable "zones" {
  type = object({
    ru-central1-a : string
  })
  default = {
    ru-central1-a = "ru-central1-a"
  }
}

variable "vpc" {
  type = map(object({
    name : string
    cidr : list(string)
  }))
  default = {
    "develop" = {
      name = "develop"
      cidr = ["10.0.1.0/24"]
    },
  }
}