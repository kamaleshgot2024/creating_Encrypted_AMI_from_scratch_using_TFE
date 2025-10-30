# Variables for AWS authentication can be provided via environment variables
# AWS_ACCESS_KEY_ID and AWS_SECRET_ACCESS_KEY

# Variable for instance type
variable "instance_type" {
  description = "The instance type to use for the base instance"
  type        = string
  default     = "t2.micro"
}

# Variable for volume size
variable "volume_size" {
  description = "The size of the root volume in GB"
  type        = number
  default     = 8
}

# Variable for AMI name
variable "ami_name" {
  description = "The name to give to the created AMI"
  type        = string
  default     = "encrypted-custom-ami"
}