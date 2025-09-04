output "nginx_public_ip" {
  value = google_compute_instance.nginx.network_interface[0].access_config[0].nat_ip
  description = "Public IP of the Nginx VM"
}
