# ==============================
# Global Variables
# ==============================

variable "aws_region" {
  description = "AWS region"
  type        = string
  default     = "ap-south-1"
}

variable "project" {
  description = "devops-assignment"
  type        = string
  default     = "devops-assignment"
}

variable "environment" {
  description = "Environment (dev/staging/prod)"
  type        = string
  default     = "dev"
}

# ==============================
# Compute (EC2)
# ==============================

variable "instance_type" {
  description = "EC2 instance type"
  type        = string
  default     = "t2.micro"
}

# ==============================
# Database (RDS)
# ==============================

variable "db_username" {
  description = "Master username for RDS"
  type        = string
}

variable "db_password" {
  description = "Master password for RDS"
  type        = string
  sensitive   = true
}

variable "backend_ami_id" {
  description = "AMI for backend EC2"
  type        = string
}

variable "backend_instance_type" {
  description = "Instance type for backend"
  type        = string
  default     = "t2.micro"
}

variable "subnet_id" {
  description = "Subnet ID for backend EC2"
  type        = string
}

variable "vpc_id" {
  description = "VPC ID where backend EC2 is launched"
  type        = string
}

variable "key_name" {
  description = "Key pair to use for EC2 instances"
  type        = string
}
