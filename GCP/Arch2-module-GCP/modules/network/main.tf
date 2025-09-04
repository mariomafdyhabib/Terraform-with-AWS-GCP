variable "project_id" {}
variable "region" {}
variable "vpc_name" {
  default = "arch2-vpc"
}
variable "public_subnet_cidr" {}
variable "public_subnet_name" {
  default = "arch2-public-subnet"
}

resource "google_compute_network" "this" {
  name                    = var.vpc_name
  auto_create_subnetworks = false
  project                 = var.project_id
}

resource "google_compute_subnetwork" "public" {
  name          = var.public_subnet_name
  ip_cidr_range = var.public_subnet_cidr
  region        = var.region
  network       = google_compute_network.this.self_link
  project       = var.project_id
}

resource "google_compute_firewall" "allow_http_ssh" {
  name    = "${var.vpc_name}-fw-http-ssh"
  network = google_compute_network.this.self_link
  project = var.project_id

  allow {
    protocol = "tcp"
    ports    = ["22", "80"]
  }

  source_ranges = ["0.0.0.0/0"]
  description   = "Allow SSH and HTTP from anywhere (adjust for production)"
}
