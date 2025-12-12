provider "aws" {
  region = "us-west-2"
}

module "s3" {
  
  source = "../../s3"
  bucket_name = "qa-sk-bucket-vincent"
  region_name = "us-west-2"
}

module "key" {
    source = "../../keypair"
    key_name = "qakey"
    rsa_bit_size = 4096
  }