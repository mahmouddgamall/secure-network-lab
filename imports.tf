import {
  to = google_compute_instance.bastion
  id = "projects/${var.project_id}/zones/${var.zone}/instances/${var.bastion_name}"
}

import {
  to = google_compute_instance.juice_shop
  id = "projects/${var.project_id}/zones/${var.zone}/instances/${var.juice_shop_name}"
}