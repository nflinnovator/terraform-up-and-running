terraform {
  required_version = ">= 1.0.0, < 2.0.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

   backend "s3" {
    bucket         = "nfl-terraform-s3-backend"
    key            = "workspaces-example/terraform.tfstate"
    region         = "eu-north-1"
    encrypt        = true
    use_lockfile   = true
  }
}

provider "aws" {
  region = "eu-north-1"
}

resource "aws_instance" "example" {
  ami           = "ami-0aba19e56f3eaec05"
  instance_type = terraform.workspace == "default" ? "t3.medium" : "t3.micro"

  tags = {
    Name = "server-${terraform.workspace}-isolated-test"
  }
}
