resource "aws_iam_user" "this" {
  name = var.iam_user_name
}


resource "aws_iam_policy" "s3_read" {
  name   = "S3ReadOnlyCustomPolicy-${var.iam_user_name}"
  policy = var.s3_read_policy
}

resource "aws_iam_user_policy_attachment" "attach" {
  user       = aws_iam_user.this.name
  policy_arn = aws_iam_policy.s3_read.arn
}
