variable "student_replicas" {
  description = "Number of student service containers"
  type        = number
  default     = 2
}

variable "billing_replicas" {
  description = "Number of billing service containers"
  type        = number
  default     = 1
}

variable "cpu_limit" {
  description = "CPU cores per container (e.g., 0.5 = 50% of one core)"
  type        = string
  default     = "0.5"
}

variable "memory_limit" {
  description = "RAM limit per container"
  type        = string
  default     = "512m"
}

