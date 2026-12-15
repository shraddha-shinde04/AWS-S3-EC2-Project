AWS S3 Bucket Access Using EC2

Project Overview
This project demonstrates how to securely access an Amazon S3 bucket from an Amazon EC2 instance using an IAM Role and AWS CLI.

The project eliminates the need to store AWS access keys on the EC2 instance by using IAM-based authentication.

Objectives
- Create an Amazon S3 bucket.
- Launch an Amazon EC2 instance.
- Create an IAM Role with S3 permissions.
- Attach the IAM Role to EC2.
- Connect to EC2 using SSH.
- Install and verify AWS CLI.
- Upload and download files between EC2 and S3.

AWS Services Used
1. **Amazon EC2:** Provides the virtual server.
2. **Amazon S3:** Stores files and objects.
3. **AWS IAM:** Manages permissions and access.
4. **AWS CLI:** Allows interaction with AWS services through commands.

Architecture

MacBook → SSH → EC2 Instance → IAM Role → Amazon S3

Implementation Steps

1. Create an S3 Bucket
Created an S3 bucket in the Asia Pacific (Mumbai) region.

2. Launch EC2 Instance
Launched an Amazon Linux 2023 EC2 instance.

3. Create IAM Role
Created an IAM Role named `EC2-S3-Access-Role` and attached the `AmazonS3FullAccess` policy for this learning project.

4. Attach IAM Role to EC2
Attached the IAM Role to the running EC2 instance.

5. Connect to EC2
Connected to EC2 using SSH from a MacBook.

6. Verify AWS CLI
Checked AWS CLI installation and verified IAM identity using:

```bash
aws --version
aws sts get-caller-identity
```
7. Access S3 from EC2

List S3 buckets:

```bash
aws s3 ls
```

Create a test file:

```bash
echo "Hello! This file is uploaded from EC2 to S3." > test.txt
```

Upload file:

```bash
aws s3 cp test.txt s3://YOUR_BUCKET_NAME/
```

List bucket objects:

```bash
aws s3 ls s3://YOUR_BUCKET_NAME/
```

Download file:

```bash
aws s3 cp s3://YOUR_BUCKET_NAME/test.txt downloaded.txt
```

Verify downloaded content:

```bash
cat downloaded.txt
```
Project Outcome
Successfully demonstrated secure communication between Amazon EC2 and Amazon S3 using an IAM Role.

Files were uploaded to and downloaded from the S3 bucket using AWS CLI.

Security Considerations
- Used IAM Role-based authentication.
- Avoided storing AWS access keys on EC2.
- Kept S3 Block Public Access enabled.
- Never committed private keys or credentials to GitHub.
- Recommended restricting IAM permissions to the required S3 bucket for production deployments.

Future Enhancements
- Implement bucket-specific IAM policies.
- Automate file uploads using shell scripts.
- Enable S3 versioning.
- Configure CloudWatch monitoring.

Technologies
AWS | Amazon EC2 | Amazon S3 | IAM | AWS CLI | Linux | Git | GitHub
Project Screenshots
1. S3 Bucket
![S3 Bucket](screenshots/s3-bucket.png)

2. EC2 Instance
![EC2 Instance](screenshots/ec2-instance.png)

3. IAM Role
![IAM Role](screenshots/iam-role.png)

4. S3 File Upload
![S3 File Upload](screenshots/s3-access.png)

Author
Created as a hands-on AWS Cloud Computing project.
