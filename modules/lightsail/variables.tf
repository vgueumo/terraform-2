variable "server_name" {
    description = "The lightsail server name"
    type = string
  
}
variable "availability_zone" {
    default = "us-east-1a"
}
  variable "bunble_id" {
    default = "nano_3_0"
}
variable "blueprint_id" {}

variable "env" {
    default = "dev"
}
variable "team" {
    default = "Dev-Team"
}
