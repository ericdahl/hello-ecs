output "url" {
  description = "URL of the load balancer"
  value       = "http://${aws_lb.default.dns_name}"
}
