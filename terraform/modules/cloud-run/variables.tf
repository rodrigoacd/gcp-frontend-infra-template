variable "project_id" {
  type = string
}

variable "region" {
  type = string
}

variable "environment" {
  type = string
}

variable "service_account_email" {
  type = string
}

variable "artifact_registry_url" {
  type = string
}

variable "image_tag" {
  type    = string
  default = "latest"
}

variable "agents" {
  type = map(object({
    min_instances = number
    max_instances = number
    cpu           = string
    memory        = string
    env_vars      = map(string)
  }))
}

variable "common_env_vars" {
  type    = map(string)
  default = {}
}
