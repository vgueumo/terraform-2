provider "aws" {
  region = "us-east-1"
}

module "s3" {
  
  source = "../../s3"
  bucket_name = "dev-sk-bucket-test-vincent"
  region_name = "us-east-1"
}

module "key" {
  source = "../../keypair"
  key_name = "devkey"
  rsa_bit_size = 4096
}

module "lightsail" {
  source = "../../lightsail"
  server_name = "dev-server"
  blueprint_id = "centos_stream_9"
}

module "lkey" {
  source = "../../lightsailkey"
  rsabits = 4096
  key_name = "devlightsailkey"
}
