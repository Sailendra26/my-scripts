output "public_ip" {
    value = aws_instance.this.public_ip
    description = "public ip of the EC2 instance"
}

output "private_ip" {
    value = aws_instance.this.private_ip
    description = "private ip of the EC2 instance"
}

output "instance_id" {
    value = aws_instance.this.id
    description = "Instance ID of the EC2 server"
}