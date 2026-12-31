# Install Docker, Nginx and supporting tools using cloud-init
locals {
  cloud_init = <<-EOF
    #cloud-config
    package_update: true

    packages:
      - docker.io
      - docker-compose-v2
      - git
      - curl
      - nginx

    users:
      - default

    write_files:
      - path: /etc/nginx/sites-available/default
        owner: root:root
        permissions: '0644'
        content: |
          server {
              listen 80 default_server;
              listen [::]:80 default_server;

              server_name _;

              location / {
                  proxy_pass http://127.0.0.1:3000;
                  proxy_http_version 1.1;

                  proxy_set_header Host $host;
                  proxy_set_header X-Real-IP $remote_addr;
                  proxy_set_header X-Forwarded-For $proxy_add_x_forwarded_for;
                  proxy_set_header X-Forwarded-Proto $scheme;
              }
          }

    runcmd:
      - systemctl enable --now docker
      - usermod -aG docker ${var.admin_username}
      - git clone --branch main --single-branch https://github.com/amir3786/nodejs-docker-cicd.git /home/${var.admin_username}/nodejs-docker-cicd
      - chown -R ${var.admin_username}:${var.admin_username} /home/${var.admin_username}/nodejs-docker-cicd
      - nginx -t
      - systemctl enable --now nginx
  EOF
}

# Create Azure Linux Virtual Machine
resource "azurerm_linux_virtual_machine" "main" {
  name                = var.vm_name
  computer_name       = var.vm_name
  resource_group_name = var.resource_group_name
  location            = var.location
  size                = var.vm_size
  admin_username      = var.admin_username

  network_interface_ids = [
    var.network_interface_id
  ]

  disable_password_authentication = true

  admin_ssh_key {
    username   = var.admin_username
    public_key = var.ssh_public_key
  }

  os_disk {
    name                 = "${var.vm_name}-osdisk"
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "ubuntu-26_04-lts"
    sku       = "server"
    version   = "latest"
  }

  custom_data = base64encode(local.cloud_init)

  tags = {
    Environment = var.environment
    Project     = "NodeJS-CICD"
    ManagedBy   = "Terraform"
  }
}
