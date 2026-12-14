variable "aws_region" {
  description = "The AWS region to create things in."
  default     = "us-west-2"
}

variable "az_count" {
  description = "Number of AZs to cover in a given AWS region"
  default     = "2"
}

variable "admin_cidr_ingress" {
  description = "CIDR allowed to reach the ECS tasks directly on tcp/8080 for debugging"
}

variable "app_image" {
  description = "Container image for the app. Pin to a commit tag (ericdahl/hello-ecs:<git-sha>) for repeatable deploys."
  default     = "ericdahl/hello-ecs:latest"
}
