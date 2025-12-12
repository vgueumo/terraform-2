
resource "aws_instance" "web" {
  ami                                  = "ami-0fa3fe0fa7920f68e"
  associate_public_ip_address          = true
  availability_zone                    = "us-east-1f"
  instance_type                        = "t3.micro"
  key_name                             = "windows-keypair"
  security_groups                      = ["launch-wizard-1"]
  tags = {
    Name = "web-imported"
  }

  vpc_security_group_ids = ["sg-0539b2ef2389d940e"]
  
}
