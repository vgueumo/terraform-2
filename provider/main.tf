provider "aws" {
  region = "us-east-1"
  alias = "useast1"
  profile = "default"
}

provider "aws" {
  region = "us-east-2"
  alias = "useast2"
  profile = "test-env"
}

// this will be created in us-east-1
resource "aws_vpc" "vpc1" {
  cidr_block = "10.0.0.0/16"
  provider = aws.useast1
}
// this will be created in us-east-2
resource "aws_vpc" "vpc2" {
  cidr_block = "192.168.0.0/16"
  provider = aws.useast2
}