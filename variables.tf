variable "region" {
  description = "The region in which to create AWS infrastructure"
  type        = string
  default     = "us-east-1"
}

variable "instance_type" {
  description = "The type of EC2 instance to use"
  type        = string
  default     = "t2.medium"
}

variable "domain_name" {
  description = "The domain name associated with the hosted zone"
  type = string
}

variable "ssh_key_name" {
  description = "The name of the SSH key"
  type        = string
  default     = "web_app_key"
}

variable "ssh_public_key" {
  description = "The content of the SSH public key"
  type        = string
  sensitive   = true
}

variable "tag_name" {
  description = "The project name; used to reference resources"
  type        = string
}
