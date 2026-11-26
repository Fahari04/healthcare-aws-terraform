
output "vpc_id" {
  description = "ID of the healthcare VPC"
  value       = aws_vpc.healthcare_vpc.id
}

output "public_subnet_id" {
  description = "ID of the public subnet"
  value       = aws_subnet.public_subnet.id
}

output "ec2_instance_id" {
  description = "ID of the healthcare EC2 instance"
  value       = aws_instance.healthcare_server.id
}

output "ec2_public_ip" {
  description = "Public IP address of the EC2 instance"
  value       = aws_instance.healthcare_server.public_ip
}

output "healthcare_website_url" {
  description = "URL of the healthcare demonstration website"
  value       = "http://${aws_instance.healthcare_server.public_ip}"
}
