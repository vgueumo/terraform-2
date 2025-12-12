//Generate an RSA private key
resource "tls_private_key" "rsa" {
  algorithm = "RSA"
  rsa_bits = var.rsa_bit_size
}

// create an AWS key pair using the public key
resource "aws_key_pair" "my_first_key" {
  key_name = var.key_name
  public_key = tls_private_key.rsa.public_key_openssh
}

// save the private key locally
resource "local_file" "my_first_key" {
   content = tls_private_key.rsa.private_key_pem
   filename = var.pem_file_name
   file_permission = "400"   # Ensure proper permissions
  }