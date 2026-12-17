variable "region" {
  type    = string
  default = "us-east-1"
}
variable "environment" {
  type = string
  validation {
    condition     = contains(["dev", "prod"], var.environment)
    error_message = "Choose dev or prod."
  }
}
variable "image" {
  type = string
  validation {
    condition     = can(regex("^public[.]ecr[.]aws/[a-z0-9-]+/[a-z0-9_./-]+:[a-zA-Z0-9_][a-zA-Z0-9_.-]{0,127}$", var.image)) && !endswith(var.image, ":latest")
    error_message = "Specify a tagged public ECR image other than latest."
  }
}
