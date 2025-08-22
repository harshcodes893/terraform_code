resource "aws_s3_bucket" "tfer--aws-accelerator-s3-access-logs-230760004579-ap-southeast-1" {
  bucket        = "aws-accelerator-s3-access-logs-230760004579-ap-southeast-1"
  force_destroy = "false"

  grant {
    id          = "2eb436a28e909c8b2bc4bee6cb9115278a6e122f4016c1ab8f9c1d5144ea2483"
    permissions = ["FULL_CONTROL"]
    type        = "CanonicalUser"
  }

  object_lock_enabled = "false"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": "s3:*",
      "Condition": {
        "Bool": {
          "aws:SecureTransport": "false"
        }
      },
      "Effect": "Deny",
      "Principal": {
        "AWS": "*"
      },
      "Resource": [
        "arn:aws:s3:::aws-accelerator-s3-access-logs-230760004579-ap-southeast-1",
        "arn:aws:s3:::aws-accelerator-s3-access-logs-230760004579-ap-southeast-1/*"
      ],
      "Sid": "deny-insecure-connections"
    },
    {
      "Action": "s3:PutObject",
      "Condition": {
        "StringEquals": {
          "aws:SourceAccount": "230760004579"
        }
      },
      "Effect": "Allow",
      "Principal": {
        "Service": "logging.s3.amazonaws.com"
      },
      "Resource": "arn:aws:s3:::aws-accelerator-s3-access-logs-230760004579-ap-southeast-1/*",
      "Sid": "Allow write access for logging service principal"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  request_payer = "BucketOwner"

  server_side_encryption_configuration {
    rule {
      apply_server_side_encryption_by_default {
        sse_algorithm = "AES256"
      }

      bucket_key_enabled = "false"
    }
  }

  tags = {
    Accelerator = "AWSAccelerator"
  }

  tags_all = {
    Accelerator = "AWSAccelerator"
  }

  versioning {
    enabled    = "true"
    mfa_delete = "false"
  }
}

resource "aws_s3_bucket" "tfer--codepipeline-ap-southeast-1-582510044017" {
  bucket        = "codepipeline-ap-southeast-1-582510044017"
  force_destroy = "false"

  grant {
    id          = "2eb436a28e909c8b2bc4bee6cb9115278a6e122f4016c1ab8f9c1d5144ea2483"
    permissions = ["FULL_CONTROL"]
    type        = "CanonicalUser"
  }

  object_lock_enabled = "false"

  policy = <<POLICY
{
  "Id": "SSEAndSSLPolicy",
  "Statement": [
    {
      "Action": "s3:PutObject",
      "Condition": {
        "StringNotEquals": {
          "s3:x-amz-server-side-encryption": "aws:kms"
        }
      },
      "Effect": "Deny",
      "Principal": "*",
      "Resource": "arn:aws:s3:::codepipeline-ap-southeast-1-582510044017/*",
      "Sid": "DenyUnEncryptedObjectUploads"
    },
    {
      "Action": "s3:*",
      "Condition": {
        "Bool": {
          "aws:SecureTransport": "false"
        }
      },
      "Effect": "Deny",
      "Principal": "*",
      "Resource": "arn:aws:s3:::codepipeline-ap-southeast-1-582510044017/*",
      "Sid": "DenyInsecureConnections"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  request_payer = "BucketOwner"

  server_side_encryption_configuration {
    rule {
      apply_server_side_encryption_by_default {
        sse_algorithm = "AES256"
      }

      bucket_key_enabled = "false"
    }
  }

  versioning {
    enabled    = "false"
    mfa_delete = "false"
  }
}
