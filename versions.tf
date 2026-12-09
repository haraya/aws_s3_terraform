# This file is for defining provider and terraform version.

# Terraform version
terraform {
    required_version = ">=1.17.3"

    # Provider version
    required_providers {
      aws = {
        source = "hashicorp/aws"
        version = "6.75.0"
      }

    }

}
