# This file is for defining variables for provider file

# Define variable for region
variable "aws_region" {
    description = "Region from AWS where I created the bucket S3"
    type = "string"
    default ="us-east-1"
}

# Define variable project name
variable "project_name" {
    description = "This is my first project using terraform in AWS"
    type = "string"
}


# Define variable environment
variable "environment" {
    description = "dev, pro"
    type = "string"
    default = "dev"
}