
aws_region = "ap-south-1"

project_name = "project03"

environment = "dev"

vpc_cidr = "10.30.0.0/16"

public_subnet_cidrs = [
  "10.30.1.0/24",
  "10.30.2.0/24"
]

instance_type = "t3.micro"

# Leave empty to automatically discover the latest Ubuntu 24.04 AMI.
ami_id = ""
