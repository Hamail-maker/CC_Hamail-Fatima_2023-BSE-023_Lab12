output "public_ip" {
  value       = aws_instance.myapp-server.public_ip
  description = "Public IP of this EC2 instance (myapp-server)"
}

output "web_ip" {
  value       = aws_instance.web.public_ip
  description = "Public IP of the web EC2 instance"
}

