resource "aws_iam_group" "group" {
  name = "cmtr-xpj56jfp-iam-group"
}

resource "aws_iam_policy" "policy" {
  name = "cmtr-xpj56jfp-iam-policy"
  policy = templatefile("${path.module}/policy.json", {
    bucket_name = var.bucket_name
  })

  tags = {
    Project = "cmtr-xpj56jfp"
  }
}

resource "aws_iam_role" "role" {
  name = "cmtr-xpj56jfp-iam-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Principal = {
        Service = "ec2.amazonaws.com"
      }
      Action = "sts:AssumeRole"
    }]
  })

  tags = {
    Project = "cmtr-xpj56jfp"
  }
}

resource "aws_iam_role_policy_attachment" "attach" {
  role       = aws_iam_role.role.name
  policy_arn = aws_iam_policy.policy.arn
}

resource "aws_iam_instance_profile" "profile" {
  name = "cmtr-xpj56jfp-iam-instance-profile"
  role = aws_iam_role.role.name

  tags = {
    Project = "cmtr-xpj56jfp"
  }
}