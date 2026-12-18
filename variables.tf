variable "organization_name" {
  type = string
}

variable "account_name" {
  type = string
}

variable "user_name" {
  type = string
}

variable "private_key_path" {
  type = string
}

variable "role_name" {
  type = string
}

variable "private_key_passphrase" {
  type      = string
  sensitive = true
}

variable "database_name" {
  type = list(string)
}

