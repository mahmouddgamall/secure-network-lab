resource "google_compute_instance" "bastion" {
  name         = var.bastion_name
  machine_type = "e2-micro" # placeholder; ignored on the imported instance
  zone         = var.zone

  tags = [var.iap_tag]

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12" # placeholder; ignored
    }
  }

  network_interface {
    network = var.vpc_name # placeholder; ignored
  }

  desired_status = "RUNNING"

  lifecycle {
    ignore_changes = [
      machine_type,
      boot_disk,
      network_interface,
      metadata,
      metadata_startup_script,
      labels,
      service_account,
      scheduling,
      shielded_instance_config,
      attached_disk,
      scratch_disk,
      guest_accelerator,
      reservation_affinity,
      network_performance_config,
      confidential_instance_config,
      advanced_machine_features,
      params,
      resource_policies,
      key_revocation_action_type,
      allow_stopping_for_update,
      deletion_protection,
      hostname,
      description,
      can_ip_forward,
      enable_display,
      min_cpu_platform,
    ]
  }
}

resource "google_compute_instance" "juice_shop" {
  name         = var.juice_shop_name
  machine_type = "e2-micro" # placeholder; ignored
  zone         = var.zone

  tags = [var.http_tag, var.internal_tag]

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12" # placeholder; ignored
    }
  }

  network_interface {
    network = var.vpc_name # placeholder; ignored
  }

  desired_status = "RUNNING"

  lifecycle {
    ignore_changes = [
      machine_type,
      boot_disk,
      network_interface,
      metadata,
      metadata_startup_script,
      labels,
      service_account,
      scheduling,
      shielded_instance_config,
      attached_disk,
      scratch_disk,
      guest_accelerator,
      reservation_affinity,
      network_performance_config,
      confidential_instance_config,
      advanced_machine_features,
      params,
      resource_policies,
      key_revocation_action_type,
      allow_stopping_for_update,
      deletion_protection,
      hostname,
      description,
      can_ip_forward,
      enable_display,
      min_cpu_platform,
    ]
  }
}