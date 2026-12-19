variable "project_id" {
  description = "Lab project ID (Connection Details panel)"
  type        = string
}

variable "region" {
  description = "Lab region"
  type        = string
}

variable "zone" {
  description = "Lab zone (both VMs are in this zone)"
  type        = string
}

variable "vpc_name" {
  description = "Existing VPC network name"
  type        = string
  default     = "acme-vpc"
}

variable "mgmt_subnet_name" {
  description = "Existing management subnet name"
  type        = string
  default     = "acme-mgmt-subnet"
}

variable "bastion_name" {
  description = "Existing bastion instance name"
  type        = string
  default     = "bastion"
}

variable "juice_shop_name" {
  description = "Existing juice-shop instance name"
  type        = string
  default     = "juice-shop"
}

variable "open_access_rule_name" {
  description = "Existing overly permissive firewall rule to remove"
  type        = string
  default     = "open-access"
}

variable "iap_tag" {
  description = "SSH IAP network tag — copy exactly from the lab's left pane"
  type        = string
}

variable "http_tag" {
  description = "HTTP network tag — copy exactly from the lab's left pane"
  type        = string
}

variable "internal_tag" {
  description = "SSH internal network tag — copy exactly from the lab's left pane"
  type        = string
}