# Create Encrypted AMI from Scratch using Terraform

This Terraform configuration creates an encrypted Amazon Machine Image (AMI) in the AWS ap-south-1 region. The setup includes creating an EC2 instance with an encrypted root volume and then creating an AMI from that instance.

## Project Structure

```
.
├── main.tf          # Main Terraform configuration
├── variables.tf     # Input variables
├── outputs.tf       # Output definitions
└── versions.tf      # Provider and Terraform version constraints
```

## Configuration Details

### main.tf
- Configures AWS provider for ap-south-1 region
- Creates an EC2 instance using the latest Amazon Linux 2 AMI
- Sets up encrypted root volume
- Creates an AMI from the instance

### versions.tf
- Specifies required AWS provider version (~> 4.0)
- Sets minimum Terraform version requirement (>= 1.0.0)

### variables.tf
Contains customizable variables with defaults:
- `instance_type`: EC2 instance type (default: "t2.micro")
- `volume_size`: Root volume size in GB (default: 8)
- `ami_name`: Name for the created AMI (default: "encrypted-custom-ami")

### outputs.tf
Defines output values:
- `ami_id`: ID of the created AMI
- `ami_arn`: ARN of the created AMI

## Prerequisites

1. Terraform installed on your machine
2. AWS credentials configured (via environment variables or AWS CLI)
3. Appropriate AWS permissions to create:
   - EC2 instances
   - AMIs
   - EBS volumes

## Usage

1. Clone or download this configuration to your local machine

2. Navigate to the project directory:
   ```bash
   cd path/to/project
   ```

3. Initialize Terraform:
   ```bash
   terraform init
   ```

4. Review the planned changes:
   ```bash
   terraform plan
   ```

5. Apply the configuration:
   ```bash
   terraform apply
   ```

6. To clean up resources:
   ```bash
   terraform destroy
   ```

## Important Notes

- This configuration creates resources in the AWS ap-south-1 region
- Creating AMIs and EC2 instances will incur costs in your AWS account
- The root volume is encrypted by default
- The configuration uses the latest Amazon Linux 2 AMI as the base image

## Cost Considerations

- EC2 instance costs while creating the AMI
- EBS volume storage costs
- AMI storage costs

## Security Features

- Root volume encryption enabled by default
- Uses latest Amazon Linux 2 AMI
- HVM virtualization type

## Customization

You can customize the configuration by modifying the variables in `variables.tf` or by providing values when running `terraform apply`:

```bash
terraform apply -var="instance_type=t3.micro" -var="volume_size=10"
```