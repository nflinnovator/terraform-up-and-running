provider "aws" {
region = "eu-north-1"
}

resource "aws_instance" "example" {
  ami = "ami-0aba19e56f3eaec05"
  instance_type = "t3.micro"

   tags = {
    Name = "terraform-example"
  }
}
