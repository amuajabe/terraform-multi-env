variable "project_name" { type = string }
variable "environment" { type = string }
variable "vpc_id" { type = string }
variable "subnet_id" { type = string }
variable "instance_type" { type = string }
variable "key_name" { type = string }
variable "ssh_allowed_cidr" {
type = string
default = "0.0.0.0/0" # restrict to YOUR_IP/32 in real usage
}