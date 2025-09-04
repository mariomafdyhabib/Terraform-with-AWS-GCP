provider "google" {
  project = var.project_id
  region  = var.region
}

# ----------------------------
# VPC
# ----------------------------
resource "google_compute_network" "main" {
  name                    = "arch1-vpc"
  auto_create_subnetworks = false
}

# ----------------------------
# Public Subnet
# ----------------------------
resource "google_compute_subnetwork" "public" {
  name          = "arch1-public-subnet"
  ip_cidr_range = var.public_subnet_cidr
  region        = var.region
  network       = google_compute_network.main.id
}

# ----------------------------
# Private Subnet
# ----------------------------
resource "google_compute_subnetwork" "private" {
  name          = "arch1-private-subnet"
  ip_cidr_range = var.private_subnet_cidr
  region        = var.region
  network       = google_compute_network.main.id
}

# ----------------------------
# Cloud Router
# ----------------------------
resource "google_compute_router" "router" {
  name    = "arch1-router"
  network = google_compute_network.main.id
  region  = var.region
}

# ----------------------------
# NAT Gateway
# ----------------------------
resource "google_compute_router_nat" "nat" {
  name                               = "arch1-nat"
  router                             = google_compute_router.router.name
  region                             = var.region
  nat_ip_allocate_option             = "AUTO_ONLY"
  source_subnetwork_ip_ranges_to_nat = "LIST_OF_SUBNETWORKS"

  subnetwork {
    name                    = google_compute_subnetwork.private.id
    source_ip_ranges_to_nat = ["ALL_IP_RANGES"]
  }
  # lifecycle {
  #   prevent_destroy = true
  # }
}

# ----------------------------
# Firewall rules (like Security Group)
# ----------------------------
resource "google_compute_firewall" "allow-ssh" {
  name    = "arch1-allow-ssh"
  network = google_compute_network.main.name

  allow {
    protocol = "tcp"
    ports    = ["22"]
  }

  source_ranges = [var.vpc_cidr]
}

# ----------------------------
# Private VM (Ubuntu instance)
# ----------------------------
resource "google_compute_instance" "private_vm" {
  name         = "arch1-private-vm"
  machine_type = var.instance_type
  zone         = var.zone

  boot_disk {
    initialize_params {
      image = var.image
    }
  }

  network_interface {
    subnetwork = google_compute_subnetwork.private.id
    # no external_ip since it’s private
  }

  metadata = {
    ssh-keys = "mario:${file("~/.ssh/id_rsa.pub")}"
  }

  tags = ["arch1-private-vm"]
}
