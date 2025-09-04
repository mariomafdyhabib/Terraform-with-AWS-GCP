variable "project_id" {}
variable "region" {}
variable "zone" {}
variable "instance_name" {
  default = "arch2-nginx-vm"
}
variable "machine_type" {
  default = "e2-micro"
}
variable "image" {
  default = "ubuntu-os-cloud/ubuntu-2204-lts"
}
variable "subnet_self_link" {}
variable "ssh_pub_key_path" {
  default = "~/.ssh/id_rsa.pub"
}
variable "ssh_public_key" {
  description = "SSH public key content"
  type        = string
}
resource "google_compute_instance" "nginx" {
  name         = var.instance_name
  project      = var.project_id
  zone         = var.zone
  machine_type = var.machine_type

  boot_disk {
    initialize_params {
      image = var.image
    }
  }

  network_interface {
    subnetwork = var.subnet_self_link
    # ephemeral external IP: access_config required for public VM
    access_config {}
  }

  # metadata = {
  #   ssh-keys = "ubuntu:${file(var.ssh_pub_key_path)}"
  # }


  # metadata = {
  #   # Add SSH key for user 'ubuntu' (GCP will create the user)
  #   ssh-keys = "ubuntu:${file(var.ssh_pub_key_path)}"
  # }
  
  # Startup script: installs nginx (Ubuntu)
  metadata_startup_script = <<-EOF
    #!/bin/bash
    apt-get update -y
    apt-get install -y nginx
    systemctl enable nginx
    systemctl start nginx
    echo "<h1>Hello from Arch2 - GCP Ubuntu Nginx</h1>" > /var/www/html/index.nginx-debian.html
  EOF

  tags = ["arch2-nginx"]
}

