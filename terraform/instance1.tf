# Fetch latest Amazon Linux AMI
data "aws_ami" "amazon_linux" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["amzn2-ami-hvm-*-x86_64-gp2"]
  }
}

# EC2 Instance
resource "aws_instance" "lab_ec2" {
  ami           = data.aws_ami.amazon_linux.id
  instance_type = var.instance_type

  tags = {
    Name = "CDAC-Lab-EC2"
  }
}

# IAM User
resource "aws_iam_user" "devops_user" {
  name = "CDAC-DevOps-XYZ"
}

# IAM Policy Document (Least Privilege)
data "aws_iam_policy_document" "ec2_control_policy" {
  statement {
    actions = [
      "ec2:StartInstances",
      "ec2:StopInstances",
      "ec2:DescribeInstances"
    ]
    resources = ["*"]
  }
}

# IAM Policy
resource "aws_iam_policy" "ec2_policy" {
  name   = "CDAC-EC2-Control-Policy"
  policy = data.aws_iam_policy_document.ec2_control_policy.json
}

# Attach Policy to User
resource "aws_iam_user_policy_attachment" "policy_attach" {
  user       = aws_iam_user.devops_user.name
  policy_arn = aws_iam_policy.ec2_policy.arn
}
