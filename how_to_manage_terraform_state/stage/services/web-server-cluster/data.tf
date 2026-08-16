data "aws_vpc" "default" {
  default = true

}

data "aws_subnets" "default" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.default.id]
  }
}

data "terraform_remote_state" "db" {
  backend = "s3"

  config = {
    bucket         = "nfl-terraform-s3-backend"
    key            = "stage/data-stores/mysql/terraform.tfstate"
    region = "eu-north-1"
  }
}
