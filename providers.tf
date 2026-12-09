# This file is for defining provider and tags for resources in AWS

# Define the provider we want to use (aws, azure, gcp..)
provider "aws" {
    
    # We define the region as variable
    region = var.aws_region

    # Define tags for applying for all resources that we use 
    default_tags {
        tags = {
            # Project and Environment are variables
            Project = var.project_name
            Environment = var.environment
            ManagedBy = "Terraform"
        }
    }
}