provider "aws" {
  region = "us-east-1"
}

resource "aws_instance" "name" {
  ami = "ami-0e58b56aa4d64231b" 
  instance_type = "t2.micro"
  
}


#provisioner (local-exec, remote-exec, file)

resource "null_resource" "name" {
  provisioner "file" {
    source = text.file
    destination = "/tmp"
  }
  provisioner "remote-exec" {
    inline = [ "sudo yum update-y" ]
  }
  provisioner "local-exec" {
    command = "sleep 4"
  }
  }