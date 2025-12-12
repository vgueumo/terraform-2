variable "key_name" {
  description = "keypair name"
  type = string
}

variable "rsa_bit_size" {
  description = "key size"
  default = 2048
  type = number
}
variable "pem_file_name" {
    description = "private key filename"
    type = string
    default = "dev.pem"
  
}