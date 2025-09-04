terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = ">= 4.0.0"
    }
  }
}

provider "google" {
  project = var.project_id
  region  = var.region
  # credentials will be taken from GOOGLE_APPLICATION_CREDENTIALS env var or from gcloud session
}

module "network" {
  source             = "./modules/network"
  project_id         = var.project_id
  region             = var.region
  public_subnet_cidr = var.public_subnet_cidr
}

module "compute" {
  source           = "./modules/compute"
  project_id       = var.project_id
  region           = var.region
  zone             = var.zone
  machine_type     = var.instance_type
  image            = var.image
  subnet_self_link = module.network.public_subnet_self_link
  ssh_public_key = var.ssh_public_key
}

# optional: output instance IP
output "nginx_ip" {
  value = module.compute.nginx_public_ip
}


terraform { 
  cloud { 
    
    organization = "mariomafdy" 

    workspaces { 
      name = "Konecta-task" 
    } 
  } 
}