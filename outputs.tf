output "aws_web-1_public_ip" {
  value       = module.myapp-web-1.public_ip
  description = "Public IP of web-1 server"
}

output "aws_web-2_public_ip" {
  value       = module.myapp-web-2.public_ip
  description = "Public IP of web-2 server"
}

output "aws_webserver_public_ip" {
  value       = module.myapp-webserver.public_ip
  description = "Public IP of the Nginx/load balancer"
}

