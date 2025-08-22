variable "project_id" {
  description = "Enter the GCP project ID"
}
variable "region" {
  description = "Enter the GCP region"
  default     = "us-central1"
}
variable "zone" {
  description = "Enter the GCP zone"
  default     = "us-central1-a"
}
variable "credentials_file" {
  description = "Path to the GCP credentials file"
  default     = "./sa.json"
}
variable "instance_name" {
  description = "Name of the VM instance"
  default     = "web-1"
}
variable "machine_type" {
  description = "Machine type for the VM instance"
  default     = "e2-micro"
}
variable "ssh_username" {
  description = "SSH username for the VM instance"
  default     = "ansible"
}
variable "ssh_public_key" {
  description = "SSH public key for the VM instance"
}