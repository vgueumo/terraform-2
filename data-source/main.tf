provider "aws" {
  region = "us-east-1"
}

data "aws_instance" "d1" {
  instance_id = "i-06394cdf12aa50c7d"
}

resource "aws_instance" "server1" {
  ami = data.aws_instance.d1.ami
  instance_type = data.aws_instance.d1.ami
  key_name = data.aws_instance.d1.key_name
  availability_zone = data.aws_instance.d1.availability_zone
}

data "aws_ami" "example" {
  #executable_users = ["self"]
  most_recent      = true
  #name_regex       = "^myami-[0-9]{3}"
  owners           = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-kernel-5.10-hvm*x86_64-ebs"]
  }

  filter {
    name   = "root-device-type"
    values = ["ebs"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}
resource "aws_instance" "server2" {
  ami = data.aws_ami.example.id
}