variable "project_name" {
type = string
}
variable "environment" {
description = "dev or prod — used for tagging"
type = string
}
variable "vpc_cidr" {
type = string
}
variable "public_subnet_cidr" {
type = string
}
variable "availability_zone" {
type = string
}