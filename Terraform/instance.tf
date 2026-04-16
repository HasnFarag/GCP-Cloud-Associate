terraform {
  required_providers {
    google = {
        source = "hashicorp/google"
        version = "~> 4.0"
    }
  }
}
provider "google" {
  project = "agile-future-490003-v2"
}
resource "google_compute_instance" "terraform_vm" {
    name = "terraform"
    machine_type = "e2-medium"
    zone= "us-west1-c"
    boot_disk {
      initialize_params {
        image = "debian-cloud/debian-12"
      }
    }
    network_interface {
      network = "default"
    }
}