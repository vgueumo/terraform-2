# create a new terraform lightsail instance
resource "aws_lightsail_instance" "example" {
  name              = var.server_name
  availability_zone = var.availability_zone
  blueprint_id      = var.blueprint_id
  bundle_id         = var.bunble_id
  //key_pair_name     = "jfkdksl"
 
  tags = {
    env = var.env
    Team = var.team
  }
}
