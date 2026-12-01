resource "google_compute_network" "vpc" {
  name                    = "cicd-demo-vpc"
  auto_create_subnetworks = false
}

resource "google_compute_subnetwork" "subnet" {
  name          = "cicd-demo-subnet"
  region        = var.region
  network       = google_compute_network.vpc.id
  ip_cidr_range = "10.20.0.0/24"
}

resource "google_compute_instance" "vm" {
  name         = "terraform-cicd-demo"
  machine_type = "e2-micro"
  zone         = var.zone

  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
      size  = 10
    }
  }

  network_interface {
    subnetwork = google_compute_subnetwork.subnet.id

    access_config {}
  }

  labels = {
    environment = var.environment
    managed_by  = "terraform"
    task        = "cicd-learning"
  }
}
