
resource "aws_lightsail_instance" "example" {
  name              = "splunk2"
  availability_zone = "us-east-1b"
  blueprint_id      = "amazon_linux_2"
  bundle_id         = "micro_3_0"
  #user_data         = file("script.sh")
  user_data         = file("splunk.sh")
  key_pair_name     = "MyNewKey"
  tags = {
    Team = "Devops"
    env = "dev"
    Created_by = "terraform"
  }
}

resource "aws_lightsail_instance_public_ports" "new_port" {
  instance_name = aws_lightsail_instance.example.name

  port_info {
    protocol  = "tcp"
    from_port = 80
    to_port   = 80
   # cidrs = ["0.0.0.0/0"]
  }

  port_info {
    protocol  = "tcp"
    from_port = 8000
    to_port   = 8000
   # cidrs = ["0.0.0.0/0"]
  }

  port_info {
    protocol  = "tcp"
    from_port = 22
    to_port   = 22
    #cidrs = ["0.0.0.0/0"]
    
  }
}
