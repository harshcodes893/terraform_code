resource "aws_s3_bucket" "tfer--aws-accelerator-s3-access-logs-230760004579-ap-southeast-3" {
  bucket        = "aws-accelerator-s3-access-logs-230760004579-ap-southeast-3"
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
        "arn:aws:s3:::aws-accelerator-s3-access-logs-230760004579-ap-southeast-3",
        "arn:aws:s3:::aws-accelerator-s3-access-logs-230760004579-ap-southeast-3/*"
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
      "Resource": "arn:aws:s3:::aws-accelerator-s3-access-logs-230760004579-ap-southeast-3/*",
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

resource "aws_s3_bucket" "tfer--cf-templates-xx9r14fw4tu5-ap-southeast-3" {
  bucket        = "cf-templates-xx9r14fw4tu5-ap-southeast-3"
  force_destroy = "false"

  grant {
    id          = "2eb436a28e909c8b2bc4bee6cb9115278a6e122f4016c1ab8f9c1d5144ea2483"
    permissions = ["FULL_CONTROL"]
    type        = "CanonicalUser"
  }

  object_lock_enabled = "false"
  request_payer       = "BucketOwner"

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

resource "aws_s3_bucket" "tfer--codepipeline-ap-southeast-3-243979608310" {
  bucket        = "codepipeline-ap-southeast-3-243979608310"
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
      "Resource": "arn:aws:s3:::codepipeline-ap-southeast-3-243979608310/*",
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
      "Resource": "arn:aws:s3:::codepipeline-ap-southeast-3-243979608310/*",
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

resource "aws_s3_bucket" "tfer--elasticbeanstalk-ap-southeast-3-230760004579" {
  bucket        = "elasticbeanstalk-ap-southeast-3-230760004579"
  force_destroy = "false"

  grant {
    id          = "2eb436a28e909c8b2bc4bee6cb9115278a6e122f4016c1ab8f9c1d5144ea2483"
    permissions = ["FULL_CONTROL"]
    type        = "CanonicalUser"
  }

  object_lock_enabled = "false"
  request_payer       = "BucketOwner"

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

resource "aws_s3_bucket" "tfer--parallax-uat-indo" {
  bucket        = "parallax-uat-indo"
  force_destroy = "false"

  grant {
    id          = "2eb436a28e909c8b2bc4bee6cb9115278a6e122f4016c1ab8f9c1d5144ea2483"
    permissions = ["FULL_CONTROL"]
    type        = "CanonicalUser"
  }

  object_lock_enabled = "false"
  request_payer       = "BucketOwner"

  server_side_encryption_configuration {
    rule {
      apply_server_side_encryption_by_default {
        sse_algorithm = "AES256"
      }

      bucket_key_enabled = "true"
    }
  }

  versioning {
    enabled    = "false"
    mfa_delete = "false"
  }
}

resource "aws_s3_bucket" "tfer--sid-cms-uat-bucket" {
  bucket = "sid-cms-uat-bucket"

  cors_rule {
    allowed_headers = ["*"]
    allowed_methods = ["GET", "HEAD", "POST", "PUT"]
    allowed_origins = ["*"]
    max_age_seconds = "0"
  }

  force_destroy = "false"

  grant {
    id          = "2eb436a28e909c8b2bc4bee6cb9115278a6e122f4016c1ab8f9c1d5144ea2483"
    permissions = ["FULL_CONTROL"]
    type        = "CanonicalUser"
  }

  object_lock_enabled = "false"

  policy = <<POLICY
{
  "Id": "PolicyForCloudFrontPrivateContent",
  "Statement": [
    {
      "Action": [
        "s3:PutObject",
        "s3:GetObject",
        "s3:DeleteObject"
      ],
      "Condition": {
        "StringEquals": {
          "AWS:SourceArn": "arn:aws:cloudfront::230760004579:distribution/EJ879CMMIC6JT"
        }
      },
      "Effect": "Allow",
      "Principal": {
        "Service": "cloudfront.amazonaws.com"
      },
      "Resource": "arn:aws:s3:::sid-cms-uat-bucket/*",
      "Sid": "AllowCloudFrontServicePrincipal"
    }
  ],
  "Version": "2008-10-17"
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

resource "aws_s3_bucket" "tfer--sid-cms-uat-env" {
  bucket        = "sid-cms-uat-env"
  force_destroy = "false"

  grant {
    id          = "2eb436a28e909c8b2bc4bee6cb9115278a6e122f4016c1ab8f9c1d5144ea2483"
    permissions = ["FULL_CONTROL"]
    type        = "CanonicalUser"
  }

  object_lock_enabled = "false"
  request_payer       = "BucketOwner"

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

resource "aws_s3_bucket" "tfer--sid-cms-uat-pipeline-logs-bucket" {
  bucket        = "sid-cms-uat-pipeline-logs-bucket"
  force_destroy = "false"

  grant {
    id          = "2eb436a28e909c8b2bc4bee6cb9115278a6e122f4016c1ab8f9c1d5144ea2483"
    permissions = ["FULL_CONTROL"]
    type        = "CanonicalUser"
  }

  object_lock_enabled = "false"
  request_payer       = "BucketOwner"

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

resource "aws_s3_bucket" "tfer--sid-cms-uat-tf-state-bucket" {
  bucket        = "sid-cms-uat-tf-state-bucket"
  force_destroy = "false"

  grant {
    id          = "2eb436a28e909c8b2bc4bee6cb9115278a6e122f4016c1ab8f9c1d5144ea2483"
    permissions = ["FULL_CONTROL"]
    type        = "CanonicalUser"
  }

  object_lock_enabled = "false"
  request_payer       = "BucketOwner"

  server_side_encryption_configuration {
    rule {
      apply_server_side_encryption_by_default {
        sse_algorithm = "AES256"
      }

      bucket_key_enabled = "true"
    }
  }

  versioning {
    enabled    = "false"
    mfa_delete = "false"
  }
}

resource "aws_s3_bucket" "tfer--sid-cms-uat-website-bucket" {
  bucket = "sid-cms-uat-website-bucket"

  cors_rule {
    allowed_headers = ["*"]
    allowed_methods = ["GET", "HEAD", "POST", "PUT"]
    allowed_origins = ["*"]
    max_age_seconds = "3000"
  }

  force_destroy = "false"

  grant {
    id          = "2eb436a28e909c8b2bc4bee6cb9115278a6e122f4016c1ab8f9c1d5144ea2483"
    permissions = ["FULL_CONTROL"]
    type        = "CanonicalUser"
  }

  object_lock_enabled = "false"

  policy = <<POLICY
{
  "Id": "PolicyForCloudFrontPrivateContent",
  "Statement": [
    {
      "Action": [
        "s3:PutObject",
        "s3:GetObject",
        "s3:DeleteObject"
      ],
      "Condition": {
        "StringEquals": {
          "AWS:SourceArn": "arn:aws:cloudfront::230760004579:distribution/E2JIOEB9HU4LL1"
        }
      },
      "Effect": "Allow",
      "Principal": {
        "Service": "cloudfront.amazonaws.com"
      },
      "Resource": "arn:aws:s3:::sid-cms-uat-website-bucket/*",
      "Sid": "AllowCloudFrontServicePrincipal"
    }
  ],
  "Version": "2008-10-17"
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
