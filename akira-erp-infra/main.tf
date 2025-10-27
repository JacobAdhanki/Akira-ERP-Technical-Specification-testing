terraform {
  required_providers {
    local = { source = "hashicorp/local" }
    null  = { source = "hashicorp/null" }
  }
}

provider "local" {}
provider "null" {}

variable "student_replicas" { default = 2 }
variable "billing_replicas" { default = 1 }
variable "cpu_limit"        { default = "0.5" }
variable "memory_limit"     { default = "512m" }

resource "null_resource" "install_docker" {
  provisioner "local-exec" {
    command = <<EOT
      sudo apt-get update -y
      sudo apt-get install -y docker.io docker-compose
      sudo systemctl enable docker
      sudo usermod -aG docker $USER
    EOT
  }
}

resource "local_file" "compose" {
  content  = file("${path.module}/docker/docker-compose.yml")
  filename = "${path.module}/docker/docker-compose.yml"
}

resource "null_resource" "deploy_akira" {
  depends_on = [null_resource.install_docker, local_file.compose]
  provisioner "local-exec" {
    command = "cd docker && docker-compose up -d --scale student-service=${var.student_replicas} --scale billing-service=${var.billing_replicas}"
  }
}

resource "null_resource" "deploy_monitoring" {
  depends_on = [null_resource.deploy_akira]
  provisioner "local-exec" {
    command = "cd docker && docker-compose up -d prometheus grafana cadvisor"
  }
}

output "akira_web_url" {
  value = "http://localhost:8080"
}

output "monitoring_urls" {
  value = {
    prometheus = "http://localhost:9090"
    grafana    = "http://localhost:3000"
    cadvisor   = "http://localhost:8081"
  }
}


