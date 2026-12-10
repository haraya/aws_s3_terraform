# My First S3 Bucket as Code: Terraform + AWS

With this project, I wanted to understand the fundamentals of Terraform: how it works, and how I can use it to automate the creation of resources in AWS.

The idea was to create an S3 bucket in AWS with Terraform, following a learning-by-doing approach, which I believe is the best way to learn.

## What It Deploys

| Resource | What it does |
|---|---|
| `aws_s3_bucket` | Creates the bucket with a unique name |
| `aws_s3_bucket_versioning` | Enables object versioning |
| `aws_s3_bucket_public_access_block` | Blocks all public access |

## Project Structure

```
├── versions.tf       # Terraform and AWS provider versions
├── providers.tf      # Provider settings and default tags
├── variables.tf      # Variable declarations
├── terraform.tfvars  # Variable values
├── main.tf           # S3 resources
├── outputs.tf        # Data displayed when `terraform apply` finishes
└── .gitignore
```


## Requirements

- Terraform >= 1.5
- AWS CLI configured (`aws configure`)
- IAM user with S3 permissions (`AmazonS3FullAccess`)

## How to Use It

```bash
terraform init       # Downloads the AWS provider
terraform fmt        # Formats the Terraform code
terraform validate   # Checks the syntax
terraform plan       # Shows what will be created, without changing anything
terraform apply      # Creates the resources
terraform output     # Displays the bucket name and ARN
terraform destroy    # Deletes all the resources that were created
```

## What I Learned

- **The workflow is `init → plan → apply → destroy`.** The `plan` step acts as a safety net: it shows exactly what will be created (`+`), modified (`~`), or destroyed (`-`) before any changes are made to the infrastructure.
- **How a resource block is structured.** The type (`aws_s3_bucket`) specifies what to create in AWS; the local name (`this`) exists only within Terraform and is used to reference the resource from other blocks.
- **References create dependencies.** When you write `bucket = aws_s3_bucket.this.id`, Terraform understands that it must create the bucket first and then its configuration.
- **Best practices from day one:** pin provider versions, apply default tags, block public access, and never hardcode credentials.

## Challenges

### 1. Credential error when running `terraform plan`

```
api error InvalidClientTokenId: The security token included in the request is invalid.
```

**Cause:** The Access Key I was using was no longer valid. The error pointed to `providers.tf`, but the code itself was fine; that file is simply where Terraform connects to AWS.

**Solution:** I created a new IAM user, generated credentials for it, and configured them with `aws configure`. I verified that they worked by running:

```bash
aws sts get-caller-identity
```

### 2. The outputs did not appear

After creating the resources, `terraform output` did not display the bucket name or ARN.

**Cause:** Outputs are saved to the state file when an `apply` or `refresh` operation runs. If `outputs.tf` is added or modified after the most recent `apply`, those outputs are not in the state yet.

**Solution:** I ran `terraform refresh` to synchronize the state, and the outputs appeared.

**Note:** `terraform refresh` is deprecated in recent versions of Terraform. The recommended command is `terraform apply -refresh-only`, which shows the detected changes and asks for confirmation before updating the state.

## Next Steps

- Store the state remotely in S3.
- Convert this bucket into a reusable module.

## Screenshots

**1. Variable values defined in `terraform.tfvars`: region, project name, and environment.**

<img width="563" height="210" alt="terraform.tfvars file with region, project name, and environment values" src="https://github.com/user-attachments/assets/bed46029-8fbd-4b6c-9ddb-33556347321d" /> <br><br>


**2. `terraform appl` created the 3 resources and displayed the bucket name and ARN as outputs.**

<img width="745" height="133" alt="terraform apply output showing bucket name and ARN" src="https://github.com/user-attachments/assets/3a344947-7151-44ec-a41a-6a5fab66cebc" />

<br><br>
**3. The bucket created by Terraform, as shown in the AWS S3 console.**

<img width="1079" height="300" alt="S3 console showing the bucket created by Terraform" src="https://github.com/user-attachments/assets/dd708248-729e-4eb3-bb21-757661d572b6" />
<br><br>

**4. `terraform destroy` removed all 3 resources, leaving no infrastructure behind.**
<img width="515" height="63" alt="image" src="https://github.com/user-attachments/assets/5a577dd7-c45d-4f9e-99e4-81dfcb79e44c" />

