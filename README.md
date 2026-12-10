# My first S3 bucket as code: Terraform + AWS

With this project I wanted to understand the foundations of Terraform, how it works and how can I automate to create resources in AWS.
The idea was create a S3 bucket in AWS using Terraform using learning by doing that is the best way to learn.

## Deploy:
<table>
  <thead>
  <th> Resource</th>
  <th> How it do </th>
  </thead>
  <tbody>
  <td>aws_s3_bucket </td>
  <td> Name of bucket</td>
    <td>aws_s3_bucket </td>
  <td> Name of bucket</td>
    <td>aws_s3_bucket </td>
  <td> Name of bucket</td>
  </tbody>
</table>

## Project Structure:
```
├── versions.tf       # Terraform version and AWS provider
├── providers.tf      # Settings for provider and default tags 
├── variables.tf      # Declare variables
├── terraform.tfvars  # Values of variables
├── main.tf           # S3 Resources 
├── outputs.tf        # Display the data when command "terraform apply" finish 
└── .gitignore
```

## How it works
```
terraform init       # Download the AWS provider
terraform fmt        # Format terraform code 
terraform validate   # Check the syntax
terraform plan       # Shows what is going to be created, without altering anything
terraform apply      # Create the resources
terraform output     # Display the name and ARN bucket
terraform destroy    # Delete all resources that were created
```
