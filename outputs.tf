# Output the ID of the created AMI
output "ami_id" {
  description = "The ID of the created encrypted AMI"
  value       = aws_ami_from_instance.encrypted_ami.id
}

# Output the ARN of the created AMI
output "ami_arn" {
  description = "The ARN of the created encrypted AMI"
  value       = aws_ami_from_instance.encrypted_ami.arn
}