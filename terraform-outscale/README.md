# Ansible application host configuration

This playbook configures an existing Debian/Ubuntu VM and deploys the Flask application as a systemd service behind a loopback-only Gunicorn listener.

It does **not** create cloud resources. Provision the host separately with Terraform, then add its IP and SSH key path to a private inventory file.

## Requirements

- Ansible Core 2.15+
- SSH access and sudo privileges on a Debian/Ubuntu target
- Terraform-created VM with Python-compatible OS image
- A valid SSH private key stored locally

## Configure inventory

```bash
cp inventory.ini.example inventory.ini
# Edit inventory.ini with your VM IP, SSH user and local private key path.
```

The real `inventory.ini` is ignored by Git. Never commit private IP details, usernames you consider sensitive, or key material.

## Run

From the repository root:

```bash
ansible-playbook -i inventory.ini playbook.yml --syntax-check
ansible-playbook -i inventory.ini playbook.yml --ask-become-pass
```

If the SSH key is protected with a passphrase, add `--ask-pass` only when needed or use ssh-agent.

The playbook:
1. Installs Python, venv and required system packages.
2. Creates a dedicated unprivileged `flaskapp` account.
3. Copies the app source from the local checkout (excluding Git and local environments).
4. Creates a virtual environment and installs pinned project requirements.
5. Initializes the SQLite database.
6. Installs and enables a hardened systemd unit running Gunicorn on `127.0.0.1:5000`.

## Verify

```bash
ansible app_servers -i inventory.ini -m command -a "systemctl is-active flask-app"
ansible app_servers -i inventory.ini -m command -a "curl -fsS http://127.0.0.1:5000/metrics"
```

The service listens on loopback only. To publish it, configure a reverse proxy with TLS and authentication as appropriate; do not expose Flask/Gunicorn directly to the internet.

## Rollback

The playbook updates the application files and restarts the service. It does not delete the VM or database. Back up `/opt/flask-app/instance` before making destructive changes.
