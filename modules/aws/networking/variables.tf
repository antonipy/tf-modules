variable "vpc_cidr" {
  description = "The CIDR block for the VPC"
  type        = string
}

variable "subnets" {
  description = <<EOT
    An object containing where the keys can be either "public" or "private", and the values are objects containing `cidr_block` and `availability_zone` for each subnet.
  EOT
  type = object({
    public = map(object({
      cidr_block        = string
      availability_zone = string
    })),
    private = map(object({
      cidr_block        = string
      availability_zone = string
    }))
  })
}

variable "region" {
  description = "The AWS region to deploy the resources"
  type        = string
  default     = "eu-west-1"
}
