terraform {
  required_version = ">= 1.8"
}

variable "unused" {
  type = string
}

output "word" {
  value = "hello"
}
