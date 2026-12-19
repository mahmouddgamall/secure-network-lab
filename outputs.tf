output "bastion_tags" {
  value = google_compute_instance.bastion.tags
}

output "juice_shop_tags" {
  value = google_compute_instance.juice_shop.tags
}

output "firewall_names" {
  value = [
    google_compute_firewall.allow_ssh_iap.name,
    google_compute_firewall.allow_http.name,
    google_compute_firewall.allow_ssh_internal.name,
  ]
}