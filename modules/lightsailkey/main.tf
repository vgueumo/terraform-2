//create key pair
resource "tls_private_key" "tls_private_key" {
  algorithm = "RSA"
  rsa_bits = var.rsabits
}
// add public key to lightsail
resource "aws_lightsail_key_pair" "lkey" {
  name = var.key_name
  public_key = tls_private_key.tls_private_key.public_key_openssh
}
// Download private key
resource "local_file" "file" {
  file_permission = 0400
  filename = local.privatekeyname
  content = tls_private_key.tls_private_key.private_key_pem
}