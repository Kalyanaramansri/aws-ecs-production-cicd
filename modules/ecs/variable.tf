variable "execution_role_arn" {
  type = string
}

variable "container_image" {
  type = string
}

variable "public_subnet_ids" {
  description = "Public subnet IDs for ECS Fargate tasks"
  type        = list(string)
}

variable "ecs_security_group_id" {
  type = string
}

variable "target_group_arn" {
  type = string
}
