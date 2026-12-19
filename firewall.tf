data "google_compute_subnetwork" "mgmt" {
  name    = var.mgmt_subnet_name
  region  = var.region
  project = var.project_id
}

resource "google_compute_firewall" "allow_ssh_iap" {
  name      = "allow-ssh-iap"
  network   = var.vpc_name
  direction = "INGRESS"

  source_ranges = ["35.235.240.0/20"]
  target_tags   = [var.iap_tag]

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }
}

resource "google_compute_firewall" "allow_http" {
  name      = "allow-http"
  network   = var.vpc_name
  direction = "INGRESS"

  source_ranges = ["0.0.0.0/0"]
  target_tags   = [var.http_tag]

  allow {
    protocol = "tcp"
    ports    = ["80"]
  }
}

resource "google_compute_firewall" "allow_ssh_internal" {
  name      = "allow-ssh-internal"
  network   = var.vpc_name
  direction = "INGRESS"

  source_ranges = [data.google_compute_subnetwork.mgmt.ip_cidr_range]
  target_tags   = [var.internal_tag]

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }
}