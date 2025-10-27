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

