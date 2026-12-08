# Ansible deployment lab

Configure an existing Debian/Ubuntu VM and deploy the Flask training application as a systemd service.

## Requirements

- Ansible Core 2.15+
- The `ansible.posix` collection (for `synchronize`)
- SSH connectivity and sudo privileges on the target
- A VM provisioned separately (for example, with `terraform-outscale/`)

## Configure a private inventory

```bash
cp inventory.ini.example inventory.ini
# Replace the example address, SSH user and key path.
ansible-galaxy collection install -r ansible/requirements.yml
```

The real `inventory.ini` is excluded from Git. Keep private keys outside the repository.

## Deploy

```bash
ansible-playbook -i inventory.ini playbook.yml --syntax-check
ansible-playbook -i inventory.ini playbook.yml --ask-become-pass
```

The playbook installs Python tooling, creates a dedicated unprivileged account, synchronizes the application source, creates a virtual environment, installs requirements, initializes the SQLite database and configures a hardened systemd unit running Gunicorn.

## Verify

```bash
ansible app_servers -i inventory.ini -m command -a "systemctl is-active flask-app"
ansible app_servers -i inventory.ini -m command -a "curl -fsS http://127.0.0.1:5000/metrics"
```

Gunicorn binds to loopback only. Put a TLS-enabled reverse proxy in front of it before providing external access. Do not expose port 5000 directly.

## Operational notes

- The playbook does not provision or destroy cloud resources.
- Back up `/opt/flask-app/instance` before destructive changes; it contains the SQLite database.
- The systemd unit uses filesystem and privilege restrictions.
- Review the playbook and target inventory before executing against any real server.
