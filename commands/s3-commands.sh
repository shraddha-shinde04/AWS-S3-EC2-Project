
#!/bin/bash

# AWS S3 Access from EC2 using IAM Role
# Region: ap-south-1

echo "Checking AWS CLI version..."
aws --version

echo "Verifying IAM Role identity..."
aws sts get-caller-identity

# Replace with your actual S3 bucket name
BUCKET_NAME="YOUR_BUCKET_NAME"

echo "Listing all S3 buckets..."
aws s3 ls

# Create a sample file
echo "Hello! This file is uploaded from EC2 to S3." > test.txt

echo "Uploading file to S3..."
aws s3 cp test.txt "s3://${BUCKET_NAME}/"

echo "Listing objects in S3..."
aws s3 ls "s3://${BUCKET_NAME}/"

echo "Downloading file from S3..."
aws s3 cp "s3://${BUCKET_NAME}/test.txt" downloaded.txt

echo "Verifying downloaded file..."
cat downloaded.txt

echo "S3 Access Project Completed Successfully!"

