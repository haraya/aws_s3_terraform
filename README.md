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
    <tr>
      <td>aws_s3_bucket </td>
  <td> Name of bucket</td>
    </tr>
    <tr>
      <td>aws_s3_bucket_versioning </td>
  <td> Enable object versioning </td>
    </tr>
    <tr>
      <td>aws_s3_bucket_public_access_block </td>
  <td> Block any public access </td>
    </tr>
 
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
<img width="235" height="371" alt="image" src="https://github.com/user-attachments/assets/135002fc-53b5-4e02-b2a4-63224665ad59" />


## Requeriments:
- Terraform >= 1.5
- AWS CLI configured (aws configure)
- IAM user with permission about S3(AmazonS3FullAccess)
  

## How it works:
```
terraform init       # Download the AWS provider
terraform fmt        # Format terraform code 
terraform validate   # Check the syntax
terraform plan       # Shows what is going to be created, without altering anything
terraform apply      # Create the resources
terraform output     # Display the name and ARN bucket
terraform destroy    # Delete all resources that were created
```

## My learning.
- The workflow is: init → plan → apply → destroy. The plan step acts as a safety net: it shows exactly what will be created (+), modified (~), or destroyed (-) before any changes are made to the infrastructure.
- How a resource block is structured. The type (aws_s3_bucket) specifies what to create in AWS; the local name (this) exists only within Terraform and is used to reference the resource from other blocks.
- References create dependencies. When you write bucket = aws_s3_bucket.this.id, Terraform understands that it must first create the bucket and then its configuration.
- Best practices from day one: pin provider versions, apply default tags, block public access, and do not hardcode credentials.

## Challenges.
#### 1. Credential error when running terraform plan.
```api error InvalidClientTokenId: The security token included in the request is invalid.```

Cause: The Access Key being used was no longer valid. The error pointed to `providers.tf`, but the code itself was fine—that file is simply the point where Terraform connects to AWS.

Solution: I created a new IAM user, generated credentials for them, and configured those credentials using `aws configure`. I verified that they worked by running:
```aws sts get-caller-identity```

#### 2. The outputs did not appear.
After creating the resources, `terraform output` did not display the bucket name or ARN.

Cause: Outputs are saved to the state file when an `apply` or `refresh` operation is performed. If `outputs.tf` is added or modified after the most recent `apply`, those outputs will not yet be present in the state.

Solution: I ran `terraform refresh` to synchronize the state, and the outputs then appeared.

## Next Steps.
- Store the state remotely in S3.
- Convert this bucket into a reusable module.


<img width="563" height="210" alt="image" src="https://github.com/user-attachments/assets/bed46029-8fbd-4b6c-9ddb-33556347321d" />

<img width="745" height="133" alt="image" src="https://github.com/user-attachments/assets/3a344947-7151-44ec-a41a-6a5fab66cebc" />

<img width="1079" height="300" alt="image" src="https://github.com/user-attachments/assets/dd708248-729e-4eb3-bb21-757661d572b6" />

<img width="482" height="68" alt="image" src="https://github.com/user-attachments/assets/2500418f-d2b3-4cef-90b5-eaa316138b5b" />



