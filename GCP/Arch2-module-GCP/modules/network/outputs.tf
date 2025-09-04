output "network_self_link" {
  value = google_compute_network.this.self_link
}

output "public_subnet_self_link" {
  value = google_compute_subnetwork.public.self_link
}
