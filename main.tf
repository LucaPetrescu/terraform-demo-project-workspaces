provider "aws" {
  region = "us-east-1"
}

data "aws_ami" "ubuntu" {
  most_recent = true

  filter {
    name   = "name"
    values = ["ubuntu/images/hvm-ssd-gp3/ubuntu-noble-24.04-amd64-server-*"]
  }

  owners = ["099720109477"]
}

# default resources
resource "aws_instance" "app_server" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = var.instance_type

  tags = {
    Name = "terraform-tutorial-instance"
  }
}

# Dev-specific resources
resource "aws_instance" "dev_instance" {
  count         = terraform.workspace == "dev" ? 1 : 0
  ami           = data.aws_ami.ubuntu.id
  instance_type = var.instance_type

  tags = {
    Name = "dev-instance"
  }
}

# QA-specific resources
resource "aws_instance" "qa_instance" {
  count         = terraform.workspace == "qa" ? 1 : 0
  ami           = data.aws_ami.ubuntu.id
  instance_type = var.instance_type

  tags = {
    Name = "qa-instance"
  }
}
