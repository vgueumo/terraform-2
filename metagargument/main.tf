
provider "aws" {
  region = "us-east-1"
}

/*
resource "aws_instance" "server1" {
  count = 2
  ami = "ami-0e58b56aa4d64231b"
  instance_type = "t2.micro" 

  tags = {
    name = "dev-${count.index}"
  }
}
*/
variable "instances_types" {
  type = list(string)
  default = [ "t2.micro", "t3.small" ]
}

resource "aws_instance" "name" {
  for_each = toset(var.instances_types)

  ami = "ami-0e58b56aa4d64231b" 
  instance_type = each.key
  lifecycle {
    create_before_destroy = true
  } 
}