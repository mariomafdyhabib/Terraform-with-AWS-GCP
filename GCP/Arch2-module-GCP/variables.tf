variable "project_id" {
  description = "GCP project ID"
  type        = string
}

variable "region" {
  description = "GCP region"
  type        = string
  default     = "us-central1"
}

variable "zone" {
  description = "GCP zone"
  type        = string
  default     = "us-central1-a"
}

variable "public_subnet_cidr" {
  description = "Public subnet CIDR"
  type        = string
  default     = "10.0.2.0/24"
}

variable "instance_type" {
  description = "GCP machine type"
  type        = string
  default     = "e2-micro"
}

variable "image" {
  description = "GCP boot image (family/project or image name)"
  type        = string
  default     = "ubuntu-os-cloud/ubuntu-2204-lts"
}

# variable "ssh_pub_key_path" {
#   description = "Path to your public SSH key for VM access"
#   type        = string
#   default     = "~/.ssh/id_rsa.pub"
# }

variable "ssh_public_key" {
  description = "Public SSH key content"
  type        = string
}
