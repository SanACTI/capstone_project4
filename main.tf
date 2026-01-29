resource "aws_iam_user" "s3_user" {
  name = "terraform-s3-read-user"
}

resource "aws_iam_user_policy" "s3_read_policy" {
  name   = "s3-read-policy"
  user   = aws_iam_user.s3_user.name
  policy = var.s3_read_policy
}

