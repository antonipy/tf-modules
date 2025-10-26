# Description

This example provisions a VPC with a public subnet, an internet gateway, and the necessary route table associations to enable internet access for resources within the public subnet. This setup is ideal for hosting publicly accessible services or applications.

# Usage
To use this example, copy the contents of this directory into your Terraform configuration and run the following commands:

```bash
terraform init
terraform apply
```

Make sure to have your AWS credentials configured properly, either through environment variables, AWS configuration files, or IAM roles if running in an AWS environment.
For more information on configuring AWS credentials, refer to the [Terraform AWS Provider documentation](https://registry.terraform.io/providers/hashicorp/aws/latest/docs#authentication-and-configuration).

# Requirements
- Terraform 1.13.0 or later
- AWS Provider 6.17.0 or later
- An AWS account with appropriate permissions to create networking resources

# Variables
This example uses the following variables, which can be customized as needed:
- `vpc_cidr`: The CIDR block for the VPC 
- `subnets`: An object containing where the keys can be either "public" or "private", and the values are objects containing `cidr_block` and `availability_zone` for each subnet
- `region`: The AWS region to deploy the resources
- `tags`: A map of tags to apply to the resources

# Outputs
This example provides the following outputs:
- `vpc_id`: The ID of the created VPC
- `public_subnet_ids`: The ID of the created public subnets
- `internet_gateway_ids`: The ID of the created internet gateways
- `route_table_ids`: The ID of the created route tables

# Cleanup
To destroy the resources created by this example, run the following command:
```bash
terraform destroy
```
