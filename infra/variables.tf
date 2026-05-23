variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "ap-south-1"
}

variable "project_name" {
  description = "Project name used for tagging"
  type        = string
  default     = "devops-drift"
}

variable "app_port" {
  description = "Port the Flask app runs on"
  type        = number
  default     = 5000
}
