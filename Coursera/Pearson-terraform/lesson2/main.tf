terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~>4.20"
    }
  }

  required_version = ">= 1.2.8"
}

provider "aws" {
  region = "eu-west-1"
}

resource "aws_instance" "lesson2" {
  ami           = "ami-0c7c4e3c6b4941f0f"
  instance_type = "t2.micro"

  tags = {
    Name = var.instance_name
  }
}


