# Terraform-Ansible-GCP

This repository demonstrates how to provision Google Cloud Platform (GCP) infrastructure using **Terraform** and configure it using **Ansible**.

---

## Project Structure

```
.
├── Infra/           # Terraform code for GCP infrastructure
│   ├── main.tf
│   ├── variables.tf
│   ├── outputs.tf
│   ├── providers.tf
│   ├── terraform.tfvars
│   ├── sa.json                # GCP service account key (DO NOT COMMIT)
│   └── ...
├── Ansible/         # Ansible playbooks and inventory
│   ├── inventory/
│   │   └── hosts.yaml
│   └── playbooks/
│       └── nginx.yaml
```

---

## Prerequisites

- [Terraform](https://www.terraform.io/downloads.html)
- [Ansible](https://docs.ansible.com/ansible/latest/installation_guide/intro_installation.html)
- [Google Cloud SDK](https://cloud.google.com/sdk/docs/install) (optional, for managing GCP)
- A GCP project and a service account with appropriate permissions

---

## Setup Instructions

### 1. **Terraform: Provision GCP Infrastructure**

- Copy your GCP service account key to `Infra/sa.json` (do **not** commit this file).
- Edit `Infra/terraform.tfvars` with your project details.
- Initialize and apply Terraform:

    ```bash
    cd Infra
    export GOOGLE_APPLICATION_CREDENTIALS="./sa.json"
    terraform init
    terraform apply
    ```

- This will create:
  - A VPC, subnet, firewall rules
  - A VM instance with SSH access
  - A GCS bucket for remote state

### 2. **Ansible: Configure the VM**

- Update `Ansible/inventory/hosts.yaml` with the public IP of your VM and SSH details.
- Run the Nginx playbook:

    ```bash
    cd ../Ansible
    ansible-playbook -i inventory/hosts.yaml playbooks/nginx.yaml
    ```

- The playbook will:
  - Install Nginx
  - Ensure it is running
  - Deploy a sample `index.html`

---

## Security & Best Practices

- **Never commit sensitive files** like `sa.json` or private SSH keys.
- Use environment variables or secret managers for credentials.
- For production, consider using [Ansible dynamic inventory](https://docs.ansible.com/ansible/latest/collections/google/cloud/gcp_compute_inventory.html) for GCP.

---

## References

- [Terraform GCP Provider](https://registry.terraform.io/providers/hashicorp/google/latest/docs)
- [Ansible GCP Guide](https://docs.ansible.com/ansible/latest/scenario_guides/guide_gce.html)
- [Google Cloud IAM](https://cloud.google.com/iam/docs/creating-managing-service-accounts)

---

##