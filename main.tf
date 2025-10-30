# Configure AWS Provider
provider "aws" {
  region = "ap-south-1"
}

# Create an Amazon Linux 2 EC2 instance
resource "aws_instance" "base_instance" {
  ami           = data.aws_ami.amazon_linux_2.id
  instance_type = "t2.micro"
  
  tags = {
    Name = "base-instance-for-ami"
  }

  root_block_device {
    volume_size = 8
    encrypted   = true
  }
}

# Create AMI from the instance
resource "aws_ami_from_instance" "encrypted_ami" {
  name               = "encrypted-custom-ami"
  source_instance_id = aws_instance.base_instance.id
  
  tags = {
    Name = "encrypted-custom-ami"
  }

  # Wait for the instance to be running and initialized
  depends_on = [aws_instance.base_instance]
}

# Data source to get the latest Amazon Linux 2 AMI
data "aws_ami" "amazon_linux_2" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}