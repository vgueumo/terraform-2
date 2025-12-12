variable "rsabits" {
  type = string
  default = "2048"
}

variable "key_name" {
  
}
variable "privatekeyfile" {
  default = var.key_name
}