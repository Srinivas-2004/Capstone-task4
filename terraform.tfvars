aws_region   = "eu-west-1"

iam_user_name = "srinivasp-s3-readuser"



s3_read_policy = <<EOF

{

  "Version": "2012-10-17",

  "Statement": [

    {

      "Effect": "Allow",

      "Action": [

        "s3:ListBucket",

        "s3:GetObject"

      ],

      "Resource": "*"

    }

  ]

}

EOF
