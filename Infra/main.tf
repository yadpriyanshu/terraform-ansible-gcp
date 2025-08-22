resource "google_compute_network" "vpc" {
  name                    = "infra-vpc"
  auto_create_subnetworks = false
}

resource "google_compute_subnetwork" "subnet" {
  name          = "infra-subnet"
  ip_cidr_range = "10.10.0.0/24"
  region        = var.region
  network       = google_compute_network.vpc.id
}

# Firewall: allow SSH (22) and HTTP (80)
resource "google_compute_firewall" "allow-ssh-http" {
  name    = "allow-ssh-http"
  network = google_compute_network.vpc.name


  allow {
    protocol = "tcp"
    ports    = ["22", "80"]
  }
  source_ranges = ["0.0.0.0/0"]
  target_tags   = ["web"]
}

# VM instance + metadata for SSH
resource "google_compute_instance" "vm" {
  name         = var.instance_name
  machine_type = var.machine_type
  zone         = var.zone
  tags         = ["web"]


  boot_disk {
    initialize_params {
      image = "debian-cloud/debian-12"
      size  = 20
      type  = "pd-balanced"
    }
  }

  network_interface {
    subnetwork = google_compute_subnetwork.subnet.id
    access_config {} # ephemeral public IP
  }


  metadata = {
    ssh-keys = "${var.ssh_username}:${var.ssh_public_key}"
  }

  metadata_startup_script = <<-EOT
#!/bin/bash
apt-get update -y
apt-get install -y python3 python3-apt
useradd -m -s /bin/bash ${var.ssh_username} || true
mkdir -p /home/${var.ssh_username}/.ssh
echo "${var.ssh_public_key}" > /home/${var.ssh_username}/.ssh/authorized_keys
chown -R ${var.ssh_username}:${var.ssh_username} /home/${var.ssh_username}/.ssh
chmod 700 /home/${var.ssh_username}/.ssh
chmod 600 /home/${var.ssh_username}/.ssh/authorized_keys
EOT
}


# Storage: a regional bucket
resource "random_id" "suffix" {
  byte_length = 4
}

resource "google_storage_bucket" "assets" {
  name     = "${var.project_id}-assets-${random_id.suffix.hex}"
  location = var.region
}