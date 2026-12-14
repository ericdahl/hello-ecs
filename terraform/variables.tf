variable "aws_region" {
  description = "AWS region to deploy into"
  type        = string
  default     = "us-west-2"
}

variable "az_count" {
  description = "Number of AZs (and public subnets) to spread the service across"
  type        = number
  default     = 2
}

variable "container_image" {
  description = "Container image to run. traefik/whoami answers HTTP requests with details about the task that served them."
  type        = string
  default     = "traefik/whoami:v1.12.0"
}

variable "desired_count" {
  description = "Number of tasks to start with; autoscaling can raise this up to max_count"
  type        = number
  default     = 2
}

variable "max_count" {
  description = "Maximum number of tasks autoscaling may run"
  type        = number
  default     = 4
}

variable "admin_cidr_ingress" {
  description = "Optional CIDR (for example your IP/32) allowed to reach the tasks directly on tcp/80, bypassing the ALB"
  type        = string
  default     = null
}
