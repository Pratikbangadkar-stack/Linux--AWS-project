variable "aws_region" {
  type    = string
  default = "ap-south-1"
}

variable "project_name" {
  type    = string
  default = "linux-ops-lab"
  validation {
    condition     = can(regex("^[a-z][a-z0-9-]{2,30}$", var.project_name))
    error_message = "Use 3 to 31 lowercase letters, digits or hyphens, starting with a letter."
  }
}

variable "instance_type" {
  type    = string
  default = "t3.micro"
}

variable "alert_email" {
  type        = string
  default     = null
  description = "Optional SNS email subscription; confirm it after deployment."
}
