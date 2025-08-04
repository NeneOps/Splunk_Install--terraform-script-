output "mypublicip" {
  value = aws_lightsail_instance.example.public_ip_address
  
}

output "bundleid" {
  value = aws_lightsail_instance.example.bundle_id
  
}

output "username" {
value = aws_lightsail_instance.example.username

}