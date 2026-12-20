output "output" {
  value = concat(
    [for web in yandex_compute_instance.web[*] : { name = web.name, id = web.id, fqdn = web.fqdn }],
  )
}