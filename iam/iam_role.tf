resource "aws_iam_role" "tfer--AWSAccelerator-AssetsAccessRole" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  description = "AWS Accelerator assets access role in workload accounts deploy ACM imported certificates."

  inline_policy {
    name   = "AssetAccessRole230760004579DefaultPolicy5BA777C1"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"s3:GetObject*\",\"s3:ListBucket\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:s3:::aws-accelerator-assets-856463869815-ap-south-1\",\"arn:aws:s3:::aws-accelerator-assets-856463869815-ap-south-1/*\"]},{\"Action\":\"acm:ImportCertificate\",\"Effect\":\"Allow\",\"Resource\":\"arn:aws:acm:*:230760004579:certificate/*\"},{\"Action\":[\"acm:RequestCertificate\",\"acm:DeleteCertificate\"],\"Effect\":\"Allow\",\"Resource\":\"*\"},{\"Action\":[\"ssm:PutParameter\",\"ssm:DeleteParameter\",\"ssm:GetParameter\"],\"Effect\":\"Allow\",\"Resource\":\"arn:aws:ssm:*:230760004579:parameter/*\"},{\"Action\":\"kms:Decrypt\",\"Effect\":\"Allow\",\"Resource\":\"arn:aws:kms:ap-south-1:856463869815:key/5dc9b34d-41f0-4182-bd04-81cbcdcd01d0\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-AssetsAccessRole"
  path                 = "/"

  tags = {
    Accelerator = "AWSAccelerator"
  }

  tags_all = {
    Accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--AWSAccelerator-CrossAccount-ServiceCatalog-Role" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Condition": {
        "StringEquals": {
          "aws:PrincipalOrgID": "o-u50ev3jt0f"
        }
      },
      "Effect": "Allow",
      "Principal": {
        "AWS": "*"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "default"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"iam:GetGroup\",\"iam:GetRole\",\"iam:GetUser\",\"iam:ListRoles\",\"servicecatalog:AcceptPortfolioShare\",\"servicecatalog:AssociatePrincipalWithPortfolio\",\"servicecatalog:DisassociatePrincipalFromPortfolio\",\"servicecatalog:ListAcceptedPortfolioShares\",\"servicecatalog:ListPrincipalsForPortfolio\"],\"Condition\":{\"ArnLike\":{\"aws:PrincipalARN\":[\"arn:aws:iam::*:role/AWSAccelerator-*\"]}},\"Effect\":\"Allow\",\"Resource\":\"*\"}]}"
  }

  max_session_duration = "3600"
  name                 = "AWSAccelerator-CrossAccount-ServiceCatalog-Role"
  path                 = "/"

  tags = {
    Accelerator = "AWSAccelerator"
  }

  tags_all = {
    Accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--AWSAccelerator-CrossAccountSsmParameterShare" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Condition": {
        "ArnLike": {
          "aws:PrincipalArn": "arn:aws:iam::*:role/AWSAccelerator*"
        },
        "StringEquals": {
          "aws:PrincipalOrgID": "o-u50ev3jt0f"
        }
      },
      "Effect": "Allow",
      "Principal": {
        "AWS": "*"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "default"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"ssm:PutParameter\",\"ssm:DeleteParameter\",\"ssm:GetParameter\"],\"Effect\":\"Allow\",\"Resource\":\"arn:aws:ssm:*:*:parameter/accelerator*\"}]}"
  }

  max_session_duration = "3600"
  name                 = "AWSAccelerator-CrossAccountSsmParameterShare"
  path                 = "/"

  tags = {
    Accelerator = "AWSAccelerator"
  }

  tags_all = {
    Accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--AWSAccelerator-LoggingSta-CustomSsmGetParameterVal-13K236LXVEP8B" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "Inline"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"ssm:GetParameters\",\"ssm:GetParameter\",\"ssm:DescribeParameters\"],\"Effect\":\"Allow\",\"Resource\":[\"*\"],\"Sid\":\"SsmGetParameterActions\"},{\"Action\":[\"sts:AssumeRole\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:iam::*:role/AWSAccelerator*\"],\"Sid\":\"StsAssumeRoleActions\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-LoggingSta-CustomSsmGetParameterVal-13K236LXVEP8B"
  path                 = "/"
}

resource "aws_iam_role" "tfer--AWSAccelerator-LoggingSta-CustomSsmGetParameterVal-182LPN8XC4668" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "Inline"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"ssm:GetParameters\",\"ssm:GetParameter\",\"ssm:DescribeParameters\"],\"Effect\":\"Allow\",\"Resource\":[\"*\"],\"Sid\":\"SsmGetParameterActions\"},{\"Action\":[\"sts:AssumeRole\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:iam::*:role/AWSAccelerator*\"],\"Sid\":\"StsAssumeRoleActions\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-LoggingSta-CustomSsmGetParameterVal-182LPN8XC4668"
  path                 = "/"
}

resource "aws_iam_role" "tfer--AWSAccelerator-LoggingSta-CustomSsmGetParameterVal-18M8UZHA97SG8" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "Inline"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"ssm:GetParameters\",\"ssm:GetParameter\",\"ssm:DescribeParameters\"],\"Effect\":\"Allow\",\"Resource\":[\"*\"],\"Sid\":\"SsmGetParameterActions\"},{\"Action\":[\"sts:AssumeRole\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:iam::*:role/AWSAccelerator*\"],\"Sid\":\"StsAssumeRoleActions\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-LoggingSta-CustomSsmGetParameterVal-18M8UZHA97SG8"
  path                 = "/"
}

resource "aws_iam_role" "tfer--AWSAccelerator-LoggingSta-CustomSsmGetParameterVal-C7Z37U0LQXXH" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "Inline"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"ssm:GetParameters\",\"ssm:GetParameter\",\"ssm:DescribeParameters\"],\"Effect\":\"Allow\",\"Resource\":[\"*\"],\"Sid\":\"SsmGetParameterActions\"},{\"Action\":[\"sts:AssumeRole\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:iam::*:role/AWSAccelerator*\"],\"Sid\":\"StsAssumeRoleActions\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-LoggingSta-CustomSsmGetParameterVal-C7Z37U0LQXXH"
  path                 = "/"
}

resource "aws_iam_role" "tfer--AWSAccelerator-LoggingSta-CustomSsmGetParameterVal-NZ9YI4MR9R7X" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "Inline"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"ssm:GetParameters\",\"ssm:GetParameter\",\"ssm:DescribeParameters\"],\"Effect\":\"Allow\",\"Resource\":[\"*\"],\"Sid\":\"SsmGetParameterActions\"},{\"Action\":[\"sts:AssumeRole\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:iam::*:role/AWSAccelerator*\"],\"Sid\":\"StsAssumeRoleActions\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-LoggingSta-CustomSsmGetParameterVal-NZ9YI4MR9R7X"
  path                 = "/"
}

resource "aws_iam_role" "tfer--AWSAccelerator-LoggingSta-CustomSsmGetParameterValu-8cOWh8m6ebGF" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "Inline"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"ssm:GetParameters\",\"ssm:GetParameter\",\"ssm:DescribeParameters\"],\"Effect\":\"Allow\",\"Resource\":[\"*\"],\"Sid\":\"SsmGetParameterActions\"},{\"Action\":[\"sts:AssumeRole\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:iam::*:role/AWSAccelerator*\"],\"Sid\":\"StsAssumeRoleActions\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-LoggingSta-CustomSsmGetParameterValu-8cOWh8m6ebGF"
  path                 = "/"
}

resource "aws_iam_role" "tfer--AWSAccelerator-LoggingSta-CustomSsmGetParameterValu-hFqh9tZgzWBh" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "Inline"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"ssm:GetParameters\",\"ssm:GetParameter\",\"ssm:DescribeParameters\"],\"Effect\":\"Allow\",\"Resource\":[\"*\"],\"Sid\":\"SsmGetParameterActions\"},{\"Action\":[\"sts:AssumeRole\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:iam::*:role/AWSAccelerator*\"],\"Sid\":\"StsAssumeRoleActions\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-LoggingSta-CustomSsmGetParameterValu-hFqh9tZgzWBh"
  path                 = "/"
}

resource "aws_iam_role" "tfer--AWSAccelerator-LoggingSta-CustomUpdateSubscription-15WVA52BHUP3I" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "Inline"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"logs:PutRetentionPolicy\",\"logs:AssociateKmsKey\",\"logs:DescribeLogGroups\",\"logs:DescribeSubscriptionFilters\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:logs:us-east-2:230760004579:log-group:*\"]},{\"Action\":[\"logs:PutSubscriptionFilter\",\"logs:DeleteSubscriptionFilter\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:logs:us-east-2:230760004579:log-group:*\",\"arn:aws:logs:us-east-2:138058721991:destination:*\"]}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-LoggingSta-CustomUpdateSubscription-15WVA52BHUP3I"
  path                 = "/"
}

resource "aws_iam_role" "tfer--AWSAccelerator-LoggingSta-CustomUpdateSubscription-1FU8UND66YUR2" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "Inline"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"logs:PutRetentionPolicy\",\"logs:AssociateKmsKey\",\"logs:DescribeLogGroups\",\"logs:DescribeSubscriptionFilters\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:logs:ap-southeast-3:230760004579:log-group:*\"]},{\"Action\":[\"logs:PutSubscriptionFilter\",\"logs:DeleteSubscriptionFilter\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:logs:ap-southeast-3:230760004579:log-group:*\",\"arn:aws:logs:ap-southeast-3:138058721991:destination:*\"]}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-LoggingSta-CustomUpdateSubscription-1FU8UND66YUR2"
  path                 = "/"
}

resource "aws_iam_role" "tfer--AWSAccelerator-LoggingSta-CustomUpdateSubscription-2CX1FLPNHZ5E" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "Inline"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"logs:PutRetentionPolicy\",\"logs:AssociateKmsKey\",\"logs:DescribeLogGroups\",\"logs:DescribeSubscriptionFilters\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:logs:ap-southeast-2:230760004579:log-group:*\"]},{\"Action\":[\"logs:PutSubscriptionFilter\",\"logs:DeleteSubscriptionFilter\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:logs:ap-southeast-2:230760004579:log-group:*\",\"arn:aws:logs:ap-southeast-2:138058721991:destination:*\"]}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-LoggingSta-CustomUpdateSubscription-2CX1FLPNHZ5E"
  path                 = "/"
}

resource "aws_iam_role" "tfer--AWSAccelerator-LoggingSta-CustomUpdateSubscription-KE9CMJXRQCX5" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "Inline"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"logs:PutRetentionPolicy\",\"logs:AssociateKmsKey\",\"logs:DescribeLogGroups\",\"logs:DescribeSubscriptionFilters\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:logs:ap-south-1:230760004579:log-group:*\"]},{\"Action\":[\"logs:PutSubscriptionFilter\",\"logs:DeleteSubscriptionFilter\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:logs:ap-south-1:230760004579:log-group:*\",\"arn:aws:logs:ap-south-1:138058721991:destination:*\"]}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-LoggingSta-CustomUpdateSubscription-KE9CMJXRQCX5"
  path                 = "/"
}

resource "aws_iam_role" "tfer--AWSAccelerator-LoggingSta-CustomUpdateSubscription-Q3KLRC4B2UCJ" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "Inline"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"logs:PutRetentionPolicy\",\"logs:AssociateKmsKey\",\"logs:DescribeLogGroups\",\"logs:DescribeSubscriptionFilters\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:logs:ap-southeast-1:230760004579:log-group:*\"]},{\"Action\":[\"logs:PutSubscriptionFilter\",\"logs:DeleteSubscriptionFilter\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:logs:ap-southeast-1:230760004579:log-group:*\",\"arn:aws:logs:ap-southeast-1:138058721991:destination:*\"]}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-LoggingSta-CustomUpdateSubscription-Q3KLRC4B2UCJ"
  path                 = "/"
}

resource "aws_iam_role" "tfer--AWSAccelerator-LoggingSta-CustomUpdateSubscriptionF-TJMRbWDdbG0D" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "Inline"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"logs:PutRetentionPolicy\",\"logs:AssociateKmsKey\",\"logs:DescribeLogGroups\",\"logs:DescribeSubscriptionFilters\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:logs:eu-central-1:230760004579:log-group:*\"]},{\"Action\":[\"logs:PutSubscriptionFilter\",\"logs:DeleteSubscriptionFilter\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:logs:eu-central-1:230760004579:log-group:*\",\"arn:aws:logs:eu-central-1:138058721991:destination:*\"]}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-LoggingSta-CustomUpdateSubscriptionF-TJMRbWDdbG0D"
  path                 = "/"
}

resource "aws_iam_role" "tfer--AWSAccelerator-LoggingSta-CustomUpdateSubscriptionF-aoHzpcsyVmxA" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "Inline"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"logs:PutRetentionPolicy\",\"logs:AssociateKmsKey\",\"logs:DescribeLogGroups\",\"logs:DescribeSubscriptionFilters\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:logs:ap-northeast-1:230760004579:log-group:*\"]},{\"Action\":[\"logs:PutSubscriptionFilter\",\"logs:DeleteSubscriptionFilter\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:logs:ap-northeast-1:230760004579:log-group:*\",\"arn:aws:logs:ap-northeast-1:138058721991:destination:*\"]}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-LoggingSta-CustomUpdateSubscriptionF-aoHzpcsyVmxA"
  path                 = "/"
}

resource "aws_iam_role" "tfer--AWSAccelerator-LoggingSta-NewCloudWatchLogsCreateE-12K3MI9D9QNZV" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "NewCloudWatchLogsCreateEventSetLogRetentionSubscriptionFunctionServiceRoleDefaultPolicy5DE2EB5C"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"logs:PutRetentionPolicy\",\"logs:AssociateKmsKey\",\"logs:DescribeLogGroups\",\"logs:DescribeSubscriptionFilters\"],\"Effect\":\"Allow\",\"Resource\":\"arn:aws:logs:ap-southeast-1:230760004579:log-group:*\"},{\"Action\":[\"logs:PutSubscriptionFilter\",\"logs:DeleteSubscriptionFilter\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:logs:ap-southeast-1:230760004579:log-group:*\",\"arn:aws:logs:ap-southeast-1:138058721991:destination:*\"]}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-LoggingSta-NewCloudWatchLogsCreateE-12K3MI9D9QNZV"
  path                 = "/"

  tags = {
    Accelerator = "AWSAccelerator"
  }

  tags_all = {
    Accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--AWSAccelerator-LoggingSta-NewCloudWatchLogsCreateE-1IVFA52AOWJHP" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "NewCloudWatchLogsCreateEventSetLogRetentionSubscriptionFunctionServiceRoleDefaultPolicy5DE2EB5C"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"logs:PutRetentionPolicy\",\"logs:AssociateKmsKey\",\"logs:DescribeLogGroups\",\"logs:DescribeSubscriptionFilters\"],\"Effect\":\"Allow\",\"Resource\":\"arn:aws:logs:ap-southeast-2:230760004579:log-group:*\"},{\"Action\":[\"logs:PutSubscriptionFilter\",\"logs:DeleteSubscriptionFilter\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:logs:ap-southeast-2:230760004579:log-group:*\",\"arn:aws:logs:ap-southeast-2:138058721991:destination:*\"]}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-LoggingSta-NewCloudWatchLogsCreateE-1IVFA52AOWJHP"
  path                 = "/"

  tags = {
    Accelerator = "AWSAccelerator"
  }

  tags_all = {
    Accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--AWSAccelerator-LoggingSta-NewCloudWatchLogsCreateE-1S64LYJLCT9TZ" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "NewCloudWatchLogsCreateEventSetLogRetentionSubscriptionFunctionServiceRoleDefaultPolicy5DE2EB5C"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"logs:PutRetentionPolicy\",\"logs:AssociateKmsKey\",\"logs:DescribeLogGroups\",\"logs:DescribeSubscriptionFilters\"],\"Effect\":\"Allow\",\"Resource\":\"arn:aws:logs:ap-south-1:230760004579:log-group:*\"},{\"Action\":[\"logs:PutSubscriptionFilter\",\"logs:DeleteSubscriptionFilter\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:logs:ap-south-1:230760004579:log-group:*\",\"arn:aws:logs:ap-south-1:138058721991:destination:*\"]}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-LoggingSta-NewCloudWatchLogsCreateE-1S64LYJLCT9TZ"
  path                 = "/"

  tags = {
    Accelerator = "AWSAccelerator"
  }

  tags_all = {
    Accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--AWSAccelerator-LoggingSta-NewCloudWatchLogsCreateE-CJQUX9NWIYOW" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "NewCloudWatchLogsCreateEventSetLogRetentionSubscriptionFunctionServiceRoleDefaultPolicy5DE2EB5C"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"logs:PutRetentionPolicy\",\"logs:AssociateKmsKey\",\"logs:DescribeLogGroups\",\"logs:DescribeSubscriptionFilters\"],\"Effect\":\"Allow\",\"Resource\":\"arn:aws:logs:ap-southeast-3:230760004579:log-group:*\"},{\"Action\":[\"logs:PutSubscriptionFilter\",\"logs:DeleteSubscriptionFilter\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:logs:ap-southeast-3:230760004579:log-group:*\",\"arn:aws:logs:ap-southeast-3:138058721991:destination:*\"]}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-LoggingSta-NewCloudWatchLogsCreateE-CJQUX9NWIYOW"
  path                 = "/"

  tags = {
    Accelerator = "AWSAccelerator"
  }

  tags_all = {
    Accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--AWSAccelerator-LoggingSta-NewCloudWatchLogsCreateE-HFJKCYH8WYMQ" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "NewCloudWatchLogsCreateEventSetLogRetentionSubscriptionFunctionServiceRoleDefaultPolicy5DE2EB5C"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"logs:PutRetentionPolicy\",\"logs:AssociateKmsKey\",\"logs:DescribeLogGroups\",\"logs:DescribeSubscriptionFilters\"],\"Effect\":\"Allow\",\"Resource\":\"arn:aws:logs:us-east-2:230760004579:log-group:*\"},{\"Action\":[\"logs:PutSubscriptionFilter\",\"logs:DeleteSubscriptionFilter\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:logs:us-east-2:230760004579:log-group:*\",\"arn:aws:logs:us-east-2:138058721991:destination:*\"]}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-LoggingSta-NewCloudWatchLogsCreateE-HFJKCYH8WYMQ"
  path                 = "/"

  tags = {
    Accelerator = "AWSAccelerator"
  }

  tags_all = {
    Accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--AWSAccelerator-LoggingSta-NewCloudWatchLogsCreateEv-GHenQ1E67Dpk" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "NewCloudWatchLogsCreateEventSetLogRetentionSubscriptionFunctionServiceRoleDefaultPolicy5DE2EB5C"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"logs:PutRetentionPolicy\",\"logs:AssociateKmsKey\",\"logs:DescribeLogGroups\",\"logs:DescribeSubscriptionFilters\"],\"Effect\":\"Allow\",\"Resource\":\"arn:aws:logs:ap-northeast-1:230760004579:log-group:*\"},{\"Action\":[\"logs:PutSubscriptionFilter\",\"logs:DeleteSubscriptionFilter\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:logs:ap-northeast-1:230760004579:log-group:*\",\"arn:aws:logs:ap-northeast-1:138058721991:destination:*\"]}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-LoggingSta-NewCloudWatchLogsCreateEv-GHenQ1E67Dpk"
  path                 = "/"

  tags = {
    Accelerator = "AWSAccelerator"
  }

  tags_all = {
    Accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--AWSAccelerator-LoggingSta-NewCloudWatchLogsCreateEv-XjExlwlNlpxv" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "NewCloudWatchLogsCreateEventSetLogRetentionSubscriptionFunctionServiceRoleDefaultPolicy5DE2EB5C"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"logs:PutRetentionPolicy\",\"logs:AssociateKmsKey\",\"logs:DescribeLogGroups\",\"logs:DescribeSubscriptionFilters\"],\"Effect\":\"Allow\",\"Resource\":\"arn:aws:logs:eu-central-1:230760004579:log-group:*\"},{\"Action\":[\"logs:PutSubscriptionFilter\",\"logs:DeleteSubscriptionFilter\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:logs:eu-central-1:230760004579:log-group:*\",\"arn:aws:logs:eu-central-1:138058721991:destination:*\"]}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-LoggingSta-NewCloudWatchLogsCreateEv-XjExlwlNlpxv"
  path                 = "/"

  tags = {
    accelerator = "AWSAccelerator"
  }

  tags_all = {
    accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--AWSAccelerator-LoggingSta-SubscriptionFilterRoleB0-1IO6B705FY5DN" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "logs.ap-southeast-2.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  description = "Role used by Subscription Filter to allow access to CloudWatch Destination"

  inline_policy {
    name   = "accessLogEvents"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":\"logs:PutLogEvents\",\"Effect\":\"Allow\",\"Resource\":\"*\"}]}"
  }

  max_session_duration = "3600"
  name                 = "AWSAccelerator-LoggingSta-SubscriptionFilterRoleB0-1IO6B705FY5DN"
  path                 = "/"

  tags = {
    Accelerator = "AWSAccelerator"
  }

  tags_all = {
    Accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--AWSAccelerator-LoggingSta-SubscriptionFilterRoleB0-1S0KEFK1AVRJO" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "logs.us-east-2.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  description = "Role used by Subscription Filter to allow access to CloudWatch Destination"

  inline_policy {
    name   = "accessLogEvents"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":\"logs:PutLogEvents\",\"Effect\":\"Allow\",\"Resource\":\"*\"}]}"
  }

  max_session_duration = "3600"
  name                 = "AWSAccelerator-LoggingSta-SubscriptionFilterRoleB0-1S0KEFK1AVRJO"
  path                 = "/"

  tags = {
    Accelerator = "AWSAccelerator"
  }

  tags_all = {
    Accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--AWSAccelerator-LoggingSta-SubscriptionFilterRoleB0-76EI4VIAYOG7" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "logs.ap-southeast-3.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  description = "Role used by Subscription Filter to allow access to CloudWatch Destination"

  inline_policy {
    name   = "accessLogEvents"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":\"logs:PutLogEvents\",\"Effect\":\"Allow\",\"Resource\":\"*\"}]}"
  }

  max_session_duration = "3600"
  name                 = "AWSAccelerator-LoggingSta-SubscriptionFilterRoleB0-76EI4VIAYOG7"
  path                 = "/"

  tags = {
    Accelerator = "AWSAccelerator"
  }

  tags_all = {
    Accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--AWSAccelerator-LoggingSta-SubscriptionFilterRoleB0-JOZ75E36JZQV" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "logs.ap-south-1.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  description = "Role used by Subscription Filter to allow access to CloudWatch Destination"

  inline_policy {
    name   = "accessLogEvents"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":\"logs:PutLogEvents\",\"Effect\":\"Allow\",\"Resource\":\"*\"}]}"
  }

  max_session_duration = "3600"
  name                 = "AWSAccelerator-LoggingSta-SubscriptionFilterRoleB0-JOZ75E36JZQV"
  path                 = "/"

  tags = {
    Accelerator = "AWSAccelerator"
  }

  tags_all = {
    Accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--AWSAccelerator-LoggingSta-SubscriptionFilterRoleB0-ZTZNRD6HA426" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "logs.ap-southeast-1.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  description = "Role used by Subscription Filter to allow access to CloudWatch Destination"

  inline_policy {
    name   = "accessLogEvents"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":\"logs:PutLogEvents\",\"Effect\":\"Allow\",\"Resource\":\"*\"}]}"
  }

  max_session_duration = "3600"
  name                 = "AWSAccelerator-LoggingSta-SubscriptionFilterRoleB0-ZTZNRD6HA426"
  path                 = "/"

  tags = {
    Accelerator = "AWSAccelerator"
  }

  tags_all = {
    Accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--AWSAccelerator-LoggingSta-SubscriptionFilterRoleB0B-N1npr6tfba9S" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "logs.eu-central-1.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  description = "Role used by Subscription Filter to allow access to CloudWatch Destination"

  inline_policy {
    name   = "accessLogEvents"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":\"logs:PutLogEvents\",\"Effect\":\"Allow\",\"Resource\":\"*\"}]}"
  }

  max_session_duration = "3600"
  name                 = "AWSAccelerator-LoggingSta-SubscriptionFilterRoleB0B-N1npr6tfba9S"
  path                 = "/"

  tags = {
    accelerator = "AWSAccelerator"
  }

  tags_all = {
    accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--AWSAccelerator-LoggingSta-SubscriptionFilterRoleB0B-tx7aGAoZL8TV" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "logs.ap-northeast-1.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  description = "Role used by Subscription Filter to allow access to CloudWatch Destination"

  inline_policy {
    name   = "accessLogEvents"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":\"logs:PutLogEvents\",\"Effect\":\"Allow\",\"Resource\":\"*\"}]}"
  }

  max_session_duration = "3600"
  name                 = "AWSAccelerator-LoggingSta-SubscriptionFilterRoleB0B-tx7aGAoZL8TV"
  path                 = "/"

  tags = {
    Accelerator = "AWSAccelerator"
  }

  tags_all = {
    Accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--AWSAccelerator-NetworkVpc-CustomDeleteDefaultVpcCu-11LPMFP8XEM9D" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "Inline"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"ec2:DeleteInternetGateway\",\"ec2:DetachInternetGateway\",\"ec2:DeleteNetworkAcl\",\"ec2:DeleteRoute\",\"ec2:DeleteSecurityGroup\",\"ec2:DeleteSubnet\",\"ec2:DeleteVpc\",\"ec2:DescribeInternetGateways\",\"ec2:DescribeNetworkAcls\",\"ec2:DescribeRouteTables\",\"ec2:DescribeSecurityGroups\",\"ec2:DescribeSubnets\",\"ec2:DescribeVpcs\"],\"Effect\":\"Allow\",\"Resource\":\"*\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-NetworkVpc-CustomDeleteDefaultVpcCu-11LPMFP8XEM9D"
  path                 = "/"
}

resource "aws_iam_role" "tfer--AWSAccelerator-NetworkVpc-CustomDeleteDefaultVpcCu-172QH6Z2SL0GH" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "Inline"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"ec2:DeleteInternetGateway\",\"ec2:DetachInternetGateway\",\"ec2:DeleteNetworkAcl\",\"ec2:DeleteRoute\",\"ec2:DeleteSecurityGroup\",\"ec2:DeleteSubnet\",\"ec2:DeleteVpc\",\"ec2:DescribeInternetGateways\",\"ec2:DescribeNetworkAcls\",\"ec2:DescribeRouteTables\",\"ec2:DescribeSecurityGroups\",\"ec2:DescribeSubnets\",\"ec2:DescribeVpcs\"],\"Effect\":\"Allow\",\"Resource\":\"*\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-NetworkVpc-CustomDeleteDefaultVpcCu-172QH6Z2SL0GH"
  path                 = "/"
}

resource "aws_iam_role" "tfer--AWSAccelerator-NetworkVpc-CustomDeleteDefaultVpcCu-1RODW66SNS4SM" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "Inline"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"ec2:DeleteInternetGateway\",\"ec2:DetachInternetGateway\",\"ec2:DeleteNetworkAcl\",\"ec2:DeleteRoute\",\"ec2:DeleteSecurityGroup\",\"ec2:DeleteSubnet\",\"ec2:DeleteVpc\",\"ec2:DescribeInternetGateways\",\"ec2:DescribeNetworkAcls\",\"ec2:DescribeRouteTables\",\"ec2:DescribeSecurityGroups\",\"ec2:DescribeSubnets\",\"ec2:DescribeVpcs\"],\"Effect\":\"Allow\",\"Resource\":\"*\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-NetworkVpc-CustomDeleteDefaultVpcCu-1RODW66SNS4SM"
  path                 = "/"
}

resource "aws_iam_role" "tfer--AWSAccelerator-NetworkVpc-CustomDeleteDefaultVpcCu-2MW7014CI7D0" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "Inline"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"ec2:DeleteInternetGateway\",\"ec2:DetachInternetGateway\",\"ec2:DeleteNetworkAcl\",\"ec2:DeleteRoute\",\"ec2:DeleteSecurityGroup\",\"ec2:DeleteSubnet\",\"ec2:DeleteVpc\",\"ec2:DescribeInternetGateways\",\"ec2:DescribeNetworkAcls\",\"ec2:DescribeRouteTables\",\"ec2:DescribeSecurityGroups\",\"ec2:DescribeSubnets\",\"ec2:DescribeVpcs\"],\"Effect\":\"Allow\",\"Resource\":\"*\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-NetworkVpc-CustomDeleteDefaultVpcCu-2MW7014CI7D0"
  path                 = "/"
}

resource "aws_iam_role" "tfer--AWSAccelerator-NetworkVpc-CustomDeleteDefaultVpcCu-BFBWT9ZTX1Q3" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "Inline"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"ec2:DeleteInternetGateway\",\"ec2:DetachInternetGateway\",\"ec2:DeleteNetworkAcl\",\"ec2:DeleteRoute\",\"ec2:DeleteSecurityGroup\",\"ec2:DeleteSubnet\",\"ec2:DeleteVpc\",\"ec2:DescribeInternetGateways\",\"ec2:DescribeNetworkAcls\",\"ec2:DescribeRouteTables\",\"ec2:DescribeSecurityGroups\",\"ec2:DescribeSubnets\",\"ec2:DescribeVpcs\"],\"Effect\":\"Allow\",\"Resource\":\"*\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-NetworkVpc-CustomDeleteDefaultVpcCu-BFBWT9ZTX1Q3"
  path                 = "/"
}

resource "aws_iam_role" "tfer--AWSAccelerator-NetworkVpc-CustomDeleteDefaultVpcCus-4sN7dcZRRvo9" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "Inline"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"ec2:DeleteInternetGateway\",\"ec2:DetachInternetGateway\",\"ec2:DeleteNetworkAcl\",\"ec2:DeleteRoute\",\"ec2:DeleteSecurityGroup\",\"ec2:DeleteSubnet\",\"ec2:DeleteVpc\",\"ec2:DescribeInternetGateways\",\"ec2:DescribeNetworkAcls\",\"ec2:DescribeRouteTables\",\"ec2:DescribeSecurityGroups\",\"ec2:DescribeSubnets\",\"ec2:DescribeVpcs\"],\"Effect\":\"Allow\",\"Resource\":\"*\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-NetworkVpc-CustomDeleteDefaultVpcCus-4sN7dcZRRvo9"
  path                 = "/"
}

resource "aws_iam_role" "tfer--AWSAccelerator-NetworkVpc-CustomDeleteDefaultVpcCus-MwVTgJuMIPaq" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "Inline"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"ec2:DeleteInternetGateway\",\"ec2:DetachInternetGateway\",\"ec2:DeleteNetworkAcl\",\"ec2:DeleteRoute\",\"ec2:DeleteSecurityGroup\",\"ec2:DeleteSubnet\",\"ec2:DeleteVpc\",\"ec2:DescribeInternetGateways\",\"ec2:DescribeNetworkAcls\",\"ec2:DescribeRouteTables\",\"ec2:DescribeSecurityGroups\",\"ec2:DescribeSubnets\",\"ec2:DescribeVpcs\"],\"Effect\":\"Allow\",\"Resource\":\"*\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-NetworkVpc-CustomDeleteDefaultVpcCus-MwVTgJuMIPaq"
  path                 = "/"
}

resource "aws_iam_role" "tfer--AWSAccelerator-Operations-CustomSsmGetParameterVal-1IDDAB44X02NM" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "Inline"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"ssm:GetParameters\",\"ssm:GetParameter\",\"ssm:DescribeParameters\"],\"Effect\":\"Allow\",\"Resource\":[\"*\"],\"Sid\":\"SsmGetParameterActions\"},{\"Action\":[\"sts:AssumeRole\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:iam::*:role/AWSAccelerator*\"],\"Sid\":\"StsAssumeRoleActions\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-Operations-CustomSsmGetParameterVal-1IDDAB44X02NM"
  path                 = "/"
}

resource "aws_iam_role" "tfer--AWSAccelerator-SecurityRe-CustomSsmGetParameterVal-112TJS2KK7SMY" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "Inline"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"ssm:GetParameters\",\"ssm:GetParameter\",\"ssm:DescribeParameters\"],\"Effect\":\"Allow\",\"Resource\":[\"*\"],\"Sid\":\"SsmGetParameterActions\"},{\"Action\":[\"sts:AssumeRole\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:iam::*:role/AWSAccelerator*\"],\"Sid\":\"StsAssumeRoleActions\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-SecurityRe-CustomSsmGetParameterVal-112TJS2KK7SMY"
  path                 = "/"
}

resource "aws_iam_role" "tfer--AWSAccelerator-SecurityRe-CustomSsmGetParameterVal-1A74AH8DQ2OIM" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "Inline"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"ssm:GetParameters\",\"ssm:GetParameter\",\"ssm:DescribeParameters\"],\"Effect\":\"Allow\",\"Resource\":[\"*\"],\"Sid\":\"SsmGetParameterActions\"},{\"Action\":[\"sts:AssumeRole\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:iam::*:role/AWSAccelerator*\"],\"Sid\":\"StsAssumeRoleActions\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-SecurityRe-CustomSsmGetParameterVal-1A74AH8DQ2OIM"
  path                 = "/"
}

resource "aws_iam_role" "tfer--AWSAccelerator-SecurityRe-CustomSsmGetParameterVal-1QBOV227BOTRS" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "Inline"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"ssm:GetParameters\",\"ssm:GetParameter\",\"ssm:DescribeParameters\"],\"Effect\":\"Allow\",\"Resource\":[\"*\"],\"Sid\":\"SsmGetParameterActions\"},{\"Action\":[\"sts:AssumeRole\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:iam::*:role/AWSAccelerator*\"],\"Sid\":\"StsAssumeRoleActions\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-SecurityRe-CustomSsmGetParameterVal-1QBOV227BOTRS"
  path                 = "/"
}

resource "aws_iam_role" "tfer--AWSAccelerator-SecurityRe-CustomSsmGetParameterVal-QNTV4ZRP5T4V" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "Inline"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"ssm:GetParameters\",\"ssm:GetParameter\",\"ssm:DescribeParameters\"],\"Effect\":\"Allow\",\"Resource\":[\"*\"],\"Sid\":\"SsmGetParameterActions\"},{\"Action\":[\"sts:AssumeRole\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:iam::*:role/AWSAccelerator*\"],\"Sid\":\"StsAssumeRoleActions\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-SecurityRe-CustomSsmGetParameterVal-QNTV4ZRP5T4V"
  path                 = "/"
}

resource "aws_iam_role" "tfer--AWSAccelerator-SecurityRe-CustomSsmGetParameterValu-9wQ5M8RKZlEi" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "Inline"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"ssm:GetParameters\",\"ssm:GetParameter\",\"ssm:DescribeParameters\"],\"Effect\":\"Allow\",\"Resource\":[\"*\"],\"Sid\":\"SsmGetParameterActions\"},{\"Action\":[\"sts:AssumeRole\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:iam::*:role/AWSAccelerator*\"],\"Sid\":\"StsAssumeRoleActions\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-SecurityRe-CustomSsmGetParameterValu-9wQ5M8RKZlEi"
  path                 = "/"
}

resource "aws_iam_role" "tfer--AWSAccelerator-SecurityRe-CustomSsmGetParameterValu-BljnHxHcfPMn" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "Inline"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"ssm:GetParameters\",\"ssm:GetParameter\",\"ssm:DescribeParameters\"],\"Effect\":\"Allow\",\"Resource\":[\"*\"],\"Sid\":\"SsmGetParameterActions\"},{\"Action\":[\"sts:AssumeRole\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:iam::*:role/AWSAccelerator*\"],\"Sid\":\"StsAssumeRoleActions\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-SecurityRe-CustomSsmGetParameterValu-BljnHxHcfPMn"
  path                 = "/"
}

resource "aws_iam_role" "tfer--AWSAccelerator-SecurityRe-CustomSsmGetParameterValu-cQ5TkB3PVPLi" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "Inline"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"ssm:GetParameters\",\"ssm:GetParameter\",\"ssm:DescribeParameters\"],\"Effect\":\"Allow\",\"Resource\":[\"*\"],\"Sid\":\"SsmGetParameterActions\"},{\"Action\":[\"sts:AssumeRole\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:iam::*:role/AWSAccelerator*\"],\"Sid\":\"StsAssumeRoleActions\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-SecurityRe-CustomSsmGetParameterValu-cQ5TkB3PVPLi"
  path                 = "/"
}

resource "aws_iam_role" "tfer--AWSAccelerator-SecurityRe-SecurityHubEventsLogSecu-1378XNT9YSVYK" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "SecurityHubEventsLogSecurityHubEventsFunctionServiceRoleDefaultPolicy519456B0"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"logs:CreateLogGroup\",\"logs:CreateLogStream\"],\"Effect\":\"Allow\",\"Resource\":\"arn:aws:logs:ap-southeast-2:230760004579:log-group:/AWSAccelerator*\"},{\"Action\":\"logs:DescribeLogGroups\",\"Effect\":\"Allow\",\"Resource\":\"arn:aws:logs:ap-southeast-2:230760004579:log-group:*\"},{\"Action\":\"logs:PutLogEvents\",\"Effect\":\"Allow\",\"Resource\":\"arn:aws:logs:ap-southeast-2:230760004579:log-group:/AWSAccelerator*:log-stream:*\"},{\"Action\":\"sns:Publish\",\"Effect\":\"Allow\",\"Resource\":\"arn:aws:sns:ap-southeast-2:230760004579:aws-accelerator-undefined\",\"Sid\":\"sns\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-SecurityRe-SecurityHubEventsLogSecu-1378XNT9YSVYK"
  path                 = "/"

  tags = {
    Accelerator = "AWSAccelerator"
  }

  tags_all = {
    Accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--AWSAccelerator-SecurityRe-SecurityHubEventsLogSecu-187V99HFWMKFS" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "SecurityHubEventsLogSecurityHubEventsFunctionServiceRoleDefaultPolicy519456B0"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"logs:CreateLogGroup\",\"logs:CreateLogStream\"],\"Effect\":\"Allow\",\"Resource\":\"arn:aws:logs:ap-southeast-3:230760004579:log-group:/AWSAccelerator*\"},{\"Action\":\"logs:DescribeLogGroups\",\"Effect\":\"Allow\",\"Resource\":\"arn:aws:logs:ap-southeast-3:230760004579:log-group:*\"},{\"Action\":\"logs:PutLogEvents\",\"Effect\":\"Allow\",\"Resource\":\"arn:aws:logs:ap-southeast-3:230760004579:log-group:/AWSAccelerator*:log-stream:*\"},{\"Action\":\"sns:Publish\",\"Effect\":\"Allow\",\"Resource\":\"arn:aws:sns:ap-southeast-3:230760004579:aws-accelerator-undefined\",\"Sid\":\"sns\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-SecurityRe-SecurityHubEventsLogSecu-187V99HFWMKFS"
  path                 = "/"

  tags = {
    Accelerator = "AWSAccelerator"
  }

  tags_all = {
    Accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--AWSAccelerator-SecurityRe-SecurityHubEventsLogSecu-1HE0YAZJTCYYF" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "SecurityHubEventsLogSecurityHubEventsFunctionServiceRoleDefaultPolicy519456B0"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"logs:CreateLogGroup\",\"logs:CreateLogStream\"],\"Effect\":\"Allow\",\"Resource\":\"arn:aws:logs:ap-southeast-1:230760004579:log-group:/AWSAccelerator*\"},{\"Action\":\"logs:DescribeLogGroups\",\"Effect\":\"Allow\",\"Resource\":\"arn:aws:logs:ap-southeast-1:230760004579:log-group:*\"},{\"Action\":\"logs:PutLogEvents\",\"Effect\":\"Allow\",\"Resource\":\"arn:aws:logs:ap-southeast-1:230760004579:log-group:/AWSAccelerator*:log-stream:*\"},{\"Action\":\"sns:Publish\",\"Effect\":\"Allow\",\"Resource\":\"arn:aws:sns:ap-southeast-1:230760004579:aws-accelerator-undefined\",\"Sid\":\"sns\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-SecurityRe-SecurityHubEventsLogSecu-1HE0YAZJTCYYF"
  path                 = "/"

  tags = {
    Accelerator = "AWSAccelerator"
  }

  tags_all = {
    Accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--AWSAccelerator-SecurityRe-SecurityHubEventsLogSecu-FANPYPKZ9J4H" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "SecurityHubEventsLogSecurityHubEventsFunctionServiceRoleDefaultPolicy519456B0"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"logs:CreateLogGroup\",\"logs:CreateLogStream\"],\"Effect\":\"Allow\",\"Resource\":\"arn:aws:logs:ap-south-1:230760004579:log-group:/AWSAccelerator*\"},{\"Action\":\"logs:DescribeLogGroups\",\"Effect\":\"Allow\",\"Resource\":\"arn:aws:logs:ap-south-1:230760004579:log-group:*\"},{\"Action\":\"logs:PutLogEvents\",\"Effect\":\"Allow\",\"Resource\":\"arn:aws:logs:ap-south-1:230760004579:log-group:/AWSAccelerator*:log-stream:*\"},{\"Action\":\"sns:Publish\",\"Effect\":\"Allow\",\"Resource\":\"arn:aws:sns:ap-south-1:230760004579:aws-accelerator-undefined\",\"Sid\":\"sns\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-SecurityRe-SecurityHubEventsLogSecu-FANPYPKZ9J4H"
  path                 = "/"

  tags = {
    Accelerator = "AWSAccelerator"
  }

  tags_all = {
    Accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--AWSAccelerator-SecurityRe-SecurityHubEventsLogSecur-GPc7o3ulAvKe" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "SecurityHubEventsLogSecurityHubEventsFunctionServiceRoleDefaultPolicy519456B0"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"logs:CreateLogGroup\",\"logs:CreateLogStream\"],\"Effect\":\"Allow\",\"Resource\":\"arn:aws:logs:eu-central-1:230760004579:log-group:/AWSAccelerator*\"},{\"Action\":\"logs:DescribeLogGroups\",\"Effect\":\"Allow\",\"Resource\":\"arn:aws:logs:eu-central-1:230760004579:log-group:*\"},{\"Action\":\"logs:PutLogEvents\",\"Effect\":\"Allow\",\"Resource\":\"arn:aws:logs:eu-central-1:230760004579:log-group:/AWSAccelerator*:log-stream:*\"},{\"Action\":\"sns:Publish\",\"Effect\":\"Allow\",\"Resource\":\"arn:aws:sns:eu-central-1:230760004579:aws-accelerator-undefined\",\"Sid\":\"sns\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-SecurityRe-SecurityHubEventsLogSecur-GPc7o3ulAvKe"
  path                 = "/"

  tags = {
    accelerator = "AWSAccelerator"
  }

  tags_all = {
    accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--AWSAccelerator-SecurityRe-SecurityHubEventsLogSecur-KuL2GWnMNOJs" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "SecurityHubEventsLogSecurityHubEventsFunctionServiceRoleDefaultPolicy519456B0"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"logs:CreateLogGroup\",\"logs:CreateLogStream\"],\"Effect\":\"Allow\",\"Resource\":\"arn:aws:logs:ap-northeast-1:230760004579:log-group:/AWSAccelerator*\"},{\"Action\":\"logs:DescribeLogGroups\",\"Effect\":\"Allow\",\"Resource\":\"arn:aws:logs:ap-northeast-1:230760004579:log-group:*\"},{\"Action\":\"logs:PutLogEvents\",\"Effect\":\"Allow\",\"Resource\":\"arn:aws:logs:ap-northeast-1:230760004579:log-group:/AWSAccelerator*:log-stream:*\"},{\"Action\":\"sns:Publish\",\"Effect\":\"Allow\",\"Resource\":\"arn:aws:sns:ap-northeast-1:230760004579:aws-accelerator-undefined\",\"Sid\":\"sns\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-SecurityRe-SecurityHubEventsLogSecur-KuL2GWnMNOJs"
  path                 = "/"

  tags = {
    Accelerator = "AWSAccelerator"
  }

  tags_all = {
    Accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--AWSAccelerator-SecurityRe-SecurityHubEventsLogSecur-USjGEu0rsnjK" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "SecurityHubEventsLogSecurityHubEventsFunctionServiceRoleDefaultPolicy519456B0"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"logs:CreateLogGroup\",\"logs:CreateLogStream\"],\"Effect\":\"Allow\",\"Resource\":\"arn:aws:logs:us-east-2:230760004579:log-group:/AWSAccelerator*\"},{\"Action\":\"logs:DescribeLogGroups\",\"Effect\":\"Allow\",\"Resource\":\"arn:aws:logs:us-east-2:230760004579:log-group:*\"},{\"Action\":\"logs:PutLogEvents\",\"Effect\":\"Allow\",\"Resource\":\"arn:aws:logs:us-east-2:230760004579:log-group:/AWSAccelerator*:log-stream:*\"},{\"Action\":\"sns:Publish\",\"Effect\":\"Allow\",\"Resource\":\"arn:aws:sns:us-east-2:230760004579:aws-accelerator-undefined\",\"Sid\":\"sns\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-SecurityRe-SecurityHubEventsLogSecur-USjGEu0rsnjK"
  path                 = "/"

  tags = {
    accelerator = "AWSAccelerator"
  }

  tags_all = {
    accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--AWSAccelerator-SecuritySt-CustomIamUpdateAccountPa-1WNYTKZNNN3X0" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "Inline"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"iam:UpdateAccountPasswordPolicy\"],\"Effect\":\"Allow\",\"Resource\":\"*\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-SecuritySt-CustomIamUpdateAccountPa-1WNYTKZNNN3X0"
  path                 = "/"
}

resource "aws_iam_role" "tfer--AWSAccelerator-SecuritySt-CustomSecurityHubBatchEn-19K4871GNBP7L" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "Inline"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"securityhub:BatchDisableStandards\",\"securityhub:BatchEnableStandards\",\"securityhub:DescribeStandards\",\"securityhub:DescribeStandardsControls\",\"securityhub:EnableSecurityHub\",\"securityhub:GetEnabledStandards\",\"securityhub:UpdateStandardsControl\"],\"Effect\":\"Allow\",\"Resource\":\"*\",\"Sid\":\"SecurityHubCreateMembersTaskSecurityHubActions\"},{\"Action\":[\"iam:CreateServiceLinkedRole\"],\"Condition\":{\"StringLike\":{\"iam:AWSServiceName\":\"securityhub.amazonaws.com\"}},\"Effect\":\"Allow\",\"Resource\":\"*\",\"Sid\":\"SecurityHubServiceLinkedRole\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-SecuritySt-CustomSecurityHubBatchEn-19K4871GNBP7L"
  path                 = "/"
}

resource "aws_iam_role" "tfer--AWSAccelerator-SecuritySt-CustomSecurityHubBatchEn-1EA7A3S17U4RF" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "Inline"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"securityhub:BatchDisableStandards\",\"securityhub:BatchEnableStandards\",\"securityhub:DescribeStandards\",\"securityhub:DescribeStandardsControls\",\"securityhub:EnableSecurityHub\",\"securityhub:GetEnabledStandards\",\"securityhub:UpdateStandardsControl\"],\"Effect\":\"Allow\",\"Resource\":\"*\",\"Sid\":\"SecurityHubCreateMembersTaskSecurityHubActions\"},{\"Action\":[\"iam:CreateServiceLinkedRole\"],\"Condition\":{\"StringLike\":{\"iam:AWSServiceName\":\"securityhub.amazonaws.com\"}},\"Effect\":\"Allow\",\"Resource\":\"*\",\"Sid\":\"SecurityHubServiceLinkedRole\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-SecuritySt-CustomSecurityHubBatchEn-1EA7A3S17U4RF"
  path                 = "/"
}

resource "aws_iam_role" "tfer--AWSAccelerator-SecuritySt-CustomSecurityHubBatchEn-1OO331LQ0VB9H" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "Inline"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"securityhub:BatchDisableStandards\",\"securityhub:BatchEnableStandards\",\"securityhub:DescribeStandards\",\"securityhub:DescribeStandardsControls\",\"securityhub:EnableSecurityHub\",\"securityhub:GetEnabledStandards\",\"securityhub:UpdateStandardsControl\"],\"Effect\":\"Allow\",\"Resource\":\"*\",\"Sid\":\"SecurityHubCreateMembersTaskSecurityHubActions\"},{\"Action\":[\"iam:CreateServiceLinkedRole\"],\"Condition\":{\"StringLike\":{\"iam:AWSServiceName\":\"securityhub.amazonaws.com\"}},\"Effect\":\"Allow\",\"Resource\":\"*\",\"Sid\":\"SecurityHubServiceLinkedRole\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-SecuritySt-CustomSecurityHubBatchEn-1OO331LQ0VB9H"
  path                 = "/"
}

resource "aws_iam_role" "tfer--AWSAccelerator-SecuritySt-CustomSecurityHubBatchEn-VGIQ0W9VDIMX" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "Inline"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"securityhub:BatchDisableStandards\",\"securityhub:BatchEnableStandards\",\"securityhub:DescribeStandards\",\"securityhub:DescribeStandardsControls\",\"securityhub:EnableSecurityHub\",\"securityhub:GetEnabledStandards\",\"securityhub:UpdateStandardsControl\"],\"Effect\":\"Allow\",\"Resource\":\"*\",\"Sid\":\"SecurityHubCreateMembersTaskSecurityHubActions\"},{\"Action\":[\"iam:CreateServiceLinkedRole\"],\"Condition\":{\"StringLike\":{\"iam:AWSServiceName\":\"securityhub.amazonaws.com\"}},\"Effect\":\"Allow\",\"Resource\":\"*\",\"Sid\":\"SecurityHubServiceLinkedRole\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-SecuritySt-CustomSecurityHubBatchEn-VGIQ0W9VDIMX"
  path                 = "/"
}

resource "aws_iam_role" "tfer--AWSAccelerator-SecuritySt-CustomSecurityHubBatchEna-MXIKSSHWPKj9" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "Inline"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"securityhub:BatchDisableStandards\",\"securityhub:BatchEnableStandards\",\"securityhub:DescribeStandards\",\"securityhub:DescribeStandardsControls\",\"securityhub:EnableSecurityHub\",\"securityhub:GetEnabledStandards\",\"securityhub:UpdateStandardsControl\"],\"Effect\":\"Allow\",\"Resource\":\"*\",\"Sid\":\"SecurityHubCreateMembersTaskSecurityHubActions\"},{\"Action\":[\"iam:CreateServiceLinkedRole\"],\"Condition\":{\"StringLike\":{\"iam:AWSServiceName\":\"securityhub.amazonaws.com\"}},\"Effect\":\"Allow\",\"Resource\":\"*\",\"Sid\":\"SecurityHubServiceLinkedRole\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-SecuritySt-CustomSecurityHubBatchEna-MXIKSSHWPKj9"
  path                 = "/"
}

resource "aws_iam_role" "tfer--AWSAccelerator-SecuritySt-CustomSecurityHubBatchEna-ms3R7t9nIq8K" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "Inline"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"securityhub:BatchDisableStandards\",\"securityhub:BatchEnableStandards\",\"securityhub:DescribeStandards\",\"securityhub:DescribeStandardsControls\",\"securityhub:EnableSecurityHub\",\"securityhub:GetEnabledStandards\",\"securityhub:UpdateStandardsControl\"],\"Effect\":\"Allow\",\"Resource\":\"*\",\"Sid\":\"SecurityHubCreateMembersTaskSecurityHubActions\"},{\"Action\":[\"iam:CreateServiceLinkedRole\"],\"Condition\":{\"StringLike\":{\"iam:AWSServiceName\":\"securityhub.amazonaws.com\"}},\"Effect\":\"Allow\",\"Resource\":\"*\",\"Sid\":\"SecurityHubServiceLinkedRole\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-SecuritySt-CustomSecurityHubBatchEna-ms3R7t9nIq8K"
  path                 = "/"
}

resource "aws_iam_role" "tfer--AWSAccelerator-SecuritySt-CustomSsmGetParameterVal-1C4FFPVDU618C" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "Inline"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"ssm:GetParameters\",\"ssm:GetParameter\",\"ssm:DescribeParameters\"],\"Effect\":\"Allow\",\"Resource\":[\"*\"],\"Sid\":\"SsmGetParameterActions\"},{\"Action\":[\"sts:AssumeRole\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:iam::*:role/AWSAccelerator*\"],\"Sid\":\"StsAssumeRoleActions\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-SecuritySt-CustomSsmGetParameterVal-1C4FFPVDU618C"
  path                 = "/"
}

resource "aws_iam_role" "tfer--AWSAccelerator-SecuritySt-CustomSsmGetParameterVal-1VZZPC3KL4RY6" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "Inline"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"ssm:GetParameters\",\"ssm:GetParameter\",\"ssm:DescribeParameters\"],\"Effect\":\"Allow\",\"Resource\":[\"*\"],\"Sid\":\"SsmGetParameterActions\"},{\"Action\":[\"sts:AssumeRole\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:iam::*:role/AWSAccelerator*\"],\"Sid\":\"StsAssumeRoleActions\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-SecuritySt-CustomSsmGetParameterVal-1VZZPC3KL4RY6"
  path                 = "/"
}

resource "aws_iam_role" "tfer--AWSAccelerator-SecuritySt-CustomSsmGetParameterVal-C7EYARWEYYKO" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "Inline"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"ssm:GetParameters\",\"ssm:GetParameter\",\"ssm:DescribeParameters\"],\"Effect\":\"Allow\",\"Resource\":[\"*\"],\"Sid\":\"SsmGetParameterActions\"},{\"Action\":[\"sts:AssumeRole\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:iam::*:role/AWSAccelerator*\"],\"Sid\":\"StsAssumeRoleActions\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-SecuritySt-CustomSsmGetParameterVal-C7EYARWEYYKO"
  path                 = "/"
}

resource "aws_iam_role" "tfer--AWSAccelerator-SecuritySt-CustomSsmGetParameterVal-DGPWD6PW23UI" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "Inline"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"ssm:GetParameters\",\"ssm:GetParameter\",\"ssm:DescribeParameters\"],\"Effect\":\"Allow\",\"Resource\":[\"*\"],\"Sid\":\"SsmGetParameterActions\"},{\"Action\":[\"sts:AssumeRole\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:iam::*:role/AWSAccelerator*\"],\"Sid\":\"StsAssumeRoleActions\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-SecuritySt-CustomSsmGetParameterVal-DGPWD6PW23UI"
  path                 = "/"
}

resource "aws_iam_role" "tfer--AWSAccelerator-SecuritySt-CustomSsmGetParameterVal-Y6HTOZUVO6J3" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "Inline"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"ssm:GetParameters\",\"ssm:GetParameter\",\"ssm:DescribeParameters\"],\"Effect\":\"Allow\",\"Resource\":[\"*\"],\"Sid\":\"SsmGetParameterActions\"},{\"Action\":[\"sts:AssumeRole\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:iam::*:role/AWSAccelerator*\"],\"Sid\":\"StsAssumeRoleActions\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-SecuritySt-CustomSsmGetParameterVal-Y6HTOZUVO6J3"
  path                 = "/"
}

resource "aws_iam_role" "tfer--AWSAccelerator-SecuritySt-CustomSsmGetParameterValu-1VgtbjdOFGXL" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "Inline"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"ssm:GetParameters\",\"ssm:GetParameter\",\"ssm:DescribeParameters\"],\"Effect\":\"Allow\",\"Resource\":[\"*\"],\"Sid\":\"SsmGetParameterActions\"},{\"Action\":[\"sts:AssumeRole\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:iam::*:role/AWSAccelerator*\"],\"Sid\":\"StsAssumeRoleActions\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-SecuritySt-CustomSsmGetParameterValu-1VgtbjdOFGXL"
  path                 = "/"
}

resource "aws_iam_role" "tfer--AWSAccelerator-SecuritySt-CustomSsmGetParameterValu-HtRDnGeJo4Mu" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "Inline"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"ssm:GetParameters\",\"ssm:GetParameter\",\"ssm:DescribeParameters\"],\"Effect\":\"Allow\",\"Resource\":[\"*\"],\"Sid\":\"SsmGetParameterActions\"},{\"Action\":[\"sts:AssumeRole\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:iam::*:role/AWSAccelerator*\"],\"Sid\":\"StsAssumeRoleActions\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "AWSAccelerator-SecuritySt-CustomSsmGetParameterValu-HtRDnGeJo4Mu"
  path                 = "/"
}

resource "aws_iam_role" "tfer--AWSCloudFormationStackSetExecutionRole" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "AWS": "arn:aws:iam::856463869815:root"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  description          = "Used to deploy StackSets"
  managed_policy_arns  = ["arn:aws:iam::aws:policy/AdministratorAccess"]
  max_session_duration = "3600"
  name                 = "AWSCloudFormationStackSetExecutionRole"
  path                 = "/"

  tags = {
    Accelerator = "AWSAccelerator"
  }

  tags_all = {
    Accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--AWSCodePipelineServiceRole-ap-southeast-1-bitbucket-frontend-pr" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "codepipeline.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  managed_policy_arns  = ["arn:aws:iam::230760004579:policy/service-role/AWSCodePipelineServiceRole-ap-southeast-1-bitbucket-frontend-product"]
  max_session_duration = "3600"
  name                 = "AWSCodePipelineServiceRole-ap-southeast-1-bitbucket-frontend-pr"
  path                 = "/service-role/"
}

resource "aws_iam_role" "tfer--AWSCodePipelineServiceRole-ap-southeast-1-sid_backend_content_u" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "codepipeline.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  managed_policy_arns  = ["arn:aws:iam::230760004579:policy/service-role/AWSCodePipelineServiceRole-ap-southeast-1-sid_backend_content_uat"]
  max_session_duration = "3600"
  name                 = "AWSCodePipelineServiceRole-ap-southeast-1-sid_backend_content_u"
  path                 = "/service-role/"
}

resource "aws_iam_role" "tfer--AWSCodePipelineServiceRole-ap-southeast-1-sid_frontend_content_" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "codepipeline.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  managed_policy_arns  = ["arn:aws:iam::230760004579:policy/service-role/AWSCodePipelineServiceRole-ap-southeast-1-sid_frontend_content_uat"]
  max_session_duration = "3600"
  name                 = "AWSCodePipelineServiceRole-ap-southeast-1-sid_frontend_content_"
  path                 = "/service-role/"
}

resource "aws_iam_role" "tfer--AWSControlTowerExecution" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "AWS": "arn:aws:iam::856463869815:root"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  managed_policy_arns  = ["arn:aws:iam::aws:policy/AdministratorAccess"]
  max_session_duration = "3600"
  name                 = "AWSControlTowerExecution"
  path                 = "/"
}

resource "aws_iam_role" "tfer--AWSReservedSSO_AWSAdministratorAccess_25e499601fd13c42" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "sts:AssumeRoleWithSAML",
        "sts:TagSession"
      ],
      "Condition": {
        "StringEquals": {
          "SAML:aud": "https://signin.aws.amazon.com/saml"
        }
      },
      "Effect": "Allow",
      "Principal": {
        "Federated": "arn:aws:iam::230760004579:saml-provider/AWSSSO_0288842baca36348_DO_NOT_DELETE"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  description          = "Provides full access to AWS services and resources"
  managed_policy_arns  = ["arn:aws:iam::aws:policy/AdministratorAccess"]
  max_session_duration = "43200"
  name                 = "AWSReservedSSO_AWSAdministratorAccess_25e499601fd13c42"
  path                 = "/aws-reserved/sso.amazonaws.com/ap-south-1/"
}

resource "aws_iam_role" "tfer--AWSReservedSSO_AWSOrganizationsFullAccess_eac0380512244711" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "sts:AssumeRoleWithSAML",
        "sts:TagSession"
      ],
      "Condition": {
        "StringEquals": {
          "SAML:aud": "https://signin.aws.amazon.com/saml"
        }
      },
      "Effect": "Allow",
      "Principal": {
        "Federated": "arn:aws:iam::230760004579:saml-provider/AWSSSO_0288842baca36348_DO_NOT_DELETE"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  description          = "Provides full access to AWS Organizations"
  managed_policy_arns  = ["arn:aws:iam::aws:policy/AWSOrganizationsFullAccess"]
  max_session_duration = "43200"
  name                 = "AWSReservedSSO_AWSOrganizationsFullAccess_eac0380512244711"
  path                 = "/aws-reserved/sso.amazonaws.com/ap-south-1/"
}

resource "aws_iam_role" "tfer--AWSReservedSSO_AWSPowerUserAccess_e97663d7870cb799" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "sts:AssumeRoleWithSAML",
        "sts:TagSession"
      ],
      "Condition": {
        "StringEquals": {
          "SAML:aud": "https://signin.aws.amazon.com/saml"
        }
      },
      "Effect": "Allow",
      "Principal": {
        "Federated": "arn:aws:iam::230760004579:saml-provider/AWSSSO_0288842baca36348_DO_NOT_DELETE"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  description          = "Provides full access to AWS services and resources, but does not allow management of Users and groups"
  managed_policy_arns  = ["arn:aws:iam::aws:policy/PowerUserAccess"]
  max_session_duration = "43200"
  name                 = "AWSReservedSSO_AWSPowerUserAccess_e97663d7870cb799"
  path                 = "/aws-reserved/sso.amazonaws.com/ap-south-1/"
}

resource "aws_iam_role" "tfer--AWSReservedSSO_AWSReadOnlyAccess_9211a4379be652a3" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "sts:AssumeRoleWithSAML",
        "sts:TagSession"
      ],
      "Condition": {
        "StringEquals": {
          "SAML:aud": "https://signin.aws.amazon.com/saml"
        }
      },
      "Effect": "Allow",
      "Principal": {
        "Federated": "arn:aws:iam::230760004579:saml-provider/AWSSSO_0288842baca36348_DO_NOT_DELETE"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  description          = "This policy grants permissions to view resources and basic metadata across all AWS services"
  managed_policy_arns  = ["arn:aws:iam::aws:policy/AWSLambda_FullAccess", "arn:aws:iam::aws:policy/job-function/ViewOnlyAccess"]
  max_session_duration = "43200"
  name                 = "AWSReservedSSO_AWSReadOnlyAccess_9211a4379be652a3"
  path                 = "/aws-reserved/sso.amazonaws.com/ap-south-1/"
}

resource "aws_iam_role" "tfer--AWSReservedSSO_Admin_VPNOnlyAccess_663ea08cd3450c9d" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "sts:AssumeRoleWithSAML",
        "sts:TagSession"
      ],
      "Condition": {
        "StringEquals": {
          "SAML:aud": "https://signin.aws.amazon.com/saml"
        }
      },
      "Effect": "Allow",
      "Principal": {
        "Federated": "arn:aws:iam::230760004579:saml-provider/AWSSSO_0288842baca36348_DO_NOT_DELETE"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  description = "This is the test permissions set to check the changes of vpn"

  inline_policy {
    name   = "AwsSSOInlinePolicy"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":\"*\",\"Condition\":{\"NotIpAddress\":{\"aws:SourceIp\":[\"13.204.122.76/32\",\"13.204.124.129/32\"]}},\"Effect\":\"Deny\",\"Resource\":\"*\",\"Sid\":\"RestrictToVPNIPs\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/AdministratorAccess"]
  max_session_duration = "43200"
  name                 = "AWSReservedSSO_Admin_VPNOnlyAccess_663ea08cd3450c9d"
  path                 = "/aws-reserved/sso.amazonaws.com/ap-south-1/"
}

resource "aws_iam_role" "tfer--AWSReservedSSO_AdministratorAccess_bc92b61d22556f27" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "sts:AssumeRoleWithSAML",
        "sts:TagSession"
      ],
      "Condition": {
        "StringEquals": {
          "SAML:aud": "https://signin.aws.amazon.com/saml"
        }
      },
      "Effect": "Allow",
      "Principal": {
        "Federated": "arn:aws:iam::230760004579:saml-provider/AWSSSO_0288842baca36348_DO_NOT_DELETE"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  managed_policy_arns  = ["arn:aws:iam::aws:policy/AdministratorAccess"]
  max_session_duration = "43200"
  name                 = "AWSReservedSSO_AdministratorAccess_bc92b61d22556f27"
  path                 = "/aws-reserved/sso.amazonaws.com/ap-south-1/"
}

resource "aws_iam_role" "tfer--AWSReservedSSO_SDPL_CMS_Developer_PermissionSet_2fe4e1af81e67cc3" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "sts:AssumeRoleWithSAML",
        "sts:TagSession"
      ],
      "Condition": {
        "StringEquals": {
          "SAML:aud": "https://signin.aws.amazon.com/saml"
        }
      },
      "Effect": "Allow",
      "Principal": {
        "Federated": "arn:aws:iam::230760004579:saml-provider/AWSSSO_0288842baca36348_DO_NOT_DELETE"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  description = "permission set for CMS developers"

  inline_policy {
    name   = "AwsSSOInlinePolicy"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"codebuild:*\"],\"Effect\":\"Allow\",\"Resource\":[\"*\",\"*\"],\"Sid\":\"Statement1\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/AWSCodeBuildAdminAccess", "arn:aws:iam::aws:policy/AWSCodePipeline_FullAccess", "arn:aws:iam::aws:policy/AmazonAPIGatewayAdministrator", "arn:aws:iam::aws:policy/AmazonECS_FullAccess", "arn:aws:iam::aws:policy/AmazonS3FullAccess", "arn:aws:iam::aws:policy/AmazonSQSFullAccess", "arn:aws:iam::aws:policy/CloudFrontFullAccess", "arn:aws:iam::aws:policy/CloudWatchFullAccess", "arn:aws:iam::aws:policy/IAMFullAccess", "arn:aws:iam::aws:policy/SecretsManagerReadWrite"]
  max_session_duration = "43200"
  name                 = "AWSReservedSSO_SDPL_CMS_Developer_PermissionSet_2fe4e1af81e67cc3"
  path                 = "/aws-reserved/sso.amazonaws.com/ap-south-1/"
}

resource "aws_iam_role" "tfer--AWSReservedSSO_VA2PT-ReadOnlyAccess_1abce75e45039264" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "sts:AssumeRoleWithSAML",
        "sts:TagSession"
      ],
      "Condition": {
        "StringEquals": {
          "SAML:aud": "https://signin.aws.amazon.com/saml"
        }
      },
      "Effect": "Allow",
      "Principal": {
        "Federated": "arn:aws:iam::230760004579:saml-provider/AWSSSO_0288842baca36348_DO_NOT_DELETE"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  description = "cost \u0026 billing"

  inline_policy {
    name   = "AwsSSOInlinePolicy"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"ec2:DescribeTransitGateways\",\"apigateway:*\",\"cloudfront:*\",\"securityhub:*\"],\"Effect\":\"Allow\",\"Resource\":[\"*\",\"*\"],\"Sid\":\"Statement1\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/AWSBillingReadOnlyAccess", "arn:aws:iam::aws:policy/AWSCodeCommitFullAccess", "arn:aws:iam::aws:policy/AWSCodePipeline_ReadOnlyAccess", "arn:aws:iam::aws:policy/AmazonAPIGatewayAdministrator", "arn:aws:iam::aws:policy/AmazonEC2FullAccess", "arn:aws:iam::aws:policy/AmazonECS_FullAccess", "arn:aws:iam::aws:policy/AmazonVPCFullAccess", "arn:aws:iam::aws:policy/CloudFrontReadOnlyAccess", "arn:aws:iam::aws:policy/CloudWatchReadOnlyAccess", "arn:aws:iam::aws:policy/ElasticLoadBalancingFullAccess"]
  max_session_duration = "43200"
  name                 = "AWSReservedSSO_VA2PT-ReadOnlyAccess_1abce75e45039264"
  path                 = "/aws-reserved/sso.amazonaws.com/ap-south-1/"
}

resource "aws_iam_role" "tfer--AWSReservedSSO_VAPT-ReadOnlyAccess_21a7ab4dab8733a1" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "sts:AssumeRoleWithSAML",
        "sts:TagSession"
      ],
      "Condition": {
        "StringEquals": {
          "SAML:aud": "https://signin.aws.amazon.com/saml"
        }
      },
      "Effect": "Allow",
      "Principal": {
        "Federated": "arn:aws:iam::230760004579:saml-provider/AWSSSO_0288842baca36348_DO_NOT_DELETE"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  managed_policy_arns  = ["arn:aws:iam::aws:policy/AmazonVPCReadOnlyAccess", "arn:aws:iam::aws:policy/CloudFrontReadOnlyAccess", "arn:aws:iam::aws:policy/CloudWatchReadOnlyAccess", "arn:aws:iam::aws:policy/ReadOnlyAccess"]
  max_session_duration = "43200"
  name                 = "AWSReservedSSO_VAPT-ReadOnlyAccess_21a7ab4dab8733a1"
  path                 = "/aws-reserved/sso.amazonaws.com/ap-south-1/"
}

resource "aws_iam_role" "tfer--AWSReservedSSO_sd-agl-developer-access_7aa0f6f4ba8860d0" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "sts:AssumeRoleWithSAML",
        "sts:TagSession"
      ],
      "Condition": {
        "StringEquals": {
          "SAML:aud": "https://signin.aws.amazon.com/saml"
        }
      },
      "Effect": "Allow",
      "Principal": {
        "Federated": "arn:aws:iam::230760004579:saml-provider/AWSSSO_0288842baca36348_DO_NOT_DELETE"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  description = "AGL Developer Permission set"

  inline_policy {
    name   = "AwsSSOInlinePolicy"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"ssm:*\",\"cognito-idp:ListUserPools\",\"cognito-idp:ListUsers\",\"cognito-idp:ListUsersInGroup\",\"cognito-idp:ListUserPoolClients\",\"cognito-idp:ListUserImportJobs\",\"cognito-idp:ListTagsForResource\",\"cognito-idp:ListResourcesForWebACL\",\"cognito-idp:ListResourceServers\",\"cognito-idp:ListIdentityProviders\",\"cognito-idp:ListGroups\",\"cognito-idp:ListDevices\",\"cognito-idp:AdminListGroupsForUser\",\"cognito-idp:AdminListDevices\",\"cognito-idp:*\",\"ses:*\",\"ec2:*\",\"apigateway:*\",\"lambda:*\",\"logs:*\",\"ecr:*\"],\"Effect\":\"Allow\",\"Resource\":[\"*\",\"*\",\"*\",\"*\",\"*\",\"*\",\"*\"],\"Sid\":\"Statement4\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/AWSCodeBuildAdminAccess", "arn:aws:iam::aws:policy/AWSCodeCommitFullAccess", "arn:aws:iam::aws:policy/AWSCodePipeline_FullAccess", "arn:aws:iam::aws:policy/AWSLambda_FullAccess", "arn:aws:iam::aws:policy/AmazonAPIGatewayAdministrator", "arn:aws:iam::aws:policy/AmazonCognitoPowerUser", "arn:aws:iam::aws:policy/AmazonECS_FullAccess", "arn:aws:iam::aws:policy/AmazonS3FullAccess", "arn:aws:iam::aws:policy/AmazonSQSFullAccess", "arn:aws:iam::aws:policy/IAMFullAccess"]
  max_session_duration = "43200"
  name                 = "AWSReservedSSO_sd-agl-developer-access_7aa0f6f4ba8860d0"
  path                 = "/aws-reserved/sso.amazonaws.com/ap-south-1/"
}

resource "aws_iam_role" "tfer--AWSReservedSSO_sd-agl-lqs-developer-access_6276d2b55bafb4de" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "sts:AssumeRoleWithSAML",
        "sts:TagSession"
      ],
      "Condition": {
        "StringEquals": {
          "SAML:aud": "https://signin.aws.amazon.com/saml"
        }
      },
      "Effect": "Allow",
      "Principal": {
        "Federated": "arn:aws:iam::230760004579:saml-provider/AWSSSO_0288842baca36348_DO_NOT_DELETE"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  description = "AGL LQS Developer Permission set"

  inline_policy {
    name   = "AwsSSOInlinePolicy"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"secretsmanager:*\",\"cloudformation:CreateChangeSet\",\"cloudformation:DescribeChangeSet\",\"cloudformation:DescribeStackResource\",\"cloudformation:DescribeStacks\",\"cloudformation:ExecuteChangeSet\",\"ec2:DescribeSecurityGroups\",\"ec2:DescribeSubnets\",\"ec2:DescribeVpcs\",\"kms:DescribeKey\",\"kms:ListAliases\",\"kms:ListKeys\",\"rds:DescribeDBClusters\",\"rds:DescribeDBInstances\",\"redshift:DescribeClusters\",\"tag:GetResources\",\"ses:*\",\"ecr:*\",\"events:*\",\"access-analyzer:*\",\"ecs:*\",\"scheduler:*\",\"ssm:*\",\"docdb-elastic:*\",\"iam:PutRolePolicy\",\"iam:PassRole\",\"iam:UpdateAssumeRolePolicy\",\"iam:CreateRole\",\"iam:*\",\"lambda:ListFunctions\",\"elasticache:*\",\"redshift-serverless:*\",\"waf-regional:*\",\"wafv2:*\",\"states:*\"],\"Effect\":\"Allow\",\"Resource\":[\"*\",\"*\",\"*\",\"*\",\"*\",\"*\",\"*\",\"*\",\"*\",\"*\",\"*\",\"*\",\"*\",\"*\"]},{\"Action\":[\"lambda:AddPermission\",\"lambda:CreateFunction\",\"lambda:GetFunction\",\"lambda:InvokeFunction\",\"lambda:UpdateFunctionConfiguration\"],\"Effect\":\"Allow\",\"Resource\":\"arn:aws:lambda:*:*:function:SecretsManager*\"},{\"Action\":[\"serverlessrepo:CreateCloudFormationChangeSet\",\"serverlessrepo:GetApplication\"],\"Effect\":\"Allow\",\"Resource\":\"arn:aws:serverlessrepo:*:*:applications/SecretsManager*\"},{\"Action\":[\"s3:GetObject\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:s3:::awsserverlessrepo-changesets*\",\"arn:aws:s3:::secrets-manager-rotation-apps-*/*\"]}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/AWSCodeBuildAdminAccess", "arn:aws:iam::aws:policy/AWSCodeCommitFullAccess", "arn:aws:iam::aws:policy/AWSCodePipeline_FullAccess", "arn:aws:iam::aws:policy/AWSLambda_FullAccess", "arn:aws:iam::aws:policy/AmazonAPIGatewayAdministrator", "arn:aws:iam::aws:policy/AmazonCognitoReadOnly", "arn:aws:iam::aws:policy/AmazonEC2FullAccess", "arn:aws:iam::aws:policy/AmazonS3FullAccess", "arn:aws:iam::aws:policy/AmazonSQSFullAccess", "arn:aws:iam::aws:policy/CloudWatchFullAccess"]
  max_session_duration = "43200"
  name                 = "AWSReservedSSO_sd-agl-lqs-developer-access_6276d2b55bafb4de"
  path                 = "/aws-reserved/sso.amazonaws.com/ap-south-1/"
}

resource "aws_iam_role" "tfer--AWSServiceRoleForAPIGateway" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "ops.apigateway.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  description          = "The Service Linked Role is used by Amazon API Gateway."
  managed_policy_arns  = ["arn:aws:iam::aws:policy/aws-service-role/APIGatewayServiceRolePolicy"]
  max_session_duration = "3600"
  name                 = "AWSServiceRoleForAPIGateway"
  path                 = "/aws-service-role/ops.apigateway.amazonaws.com/"
}

resource "aws_iam_role" "tfer--AWSServiceRoleForAWSControlTower" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "controltower.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  description          = "Provides access to AWS Resources managed or used by AWS Control Tower"
  managed_policy_arns  = ["arn:aws:iam::aws:policy/aws-service-role/AWSControlTowerAccountServiceRolePolicy"]
  max_session_duration = "3600"
  name                 = "AWSServiceRoleForAWSControlTower"
  path                 = "/aws-service-role/controltower.amazonaws.com/"
}

resource "aws_iam_role" "tfer--AWSServiceRoleForAccessAnalyzer" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "access-analyzer.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  managed_policy_arns  = ["arn:aws:iam::aws:policy/aws-service-role/AccessAnalyzerServiceRolePolicy"]
  max_session_duration = "3600"
  name                 = "AWSServiceRoleForAccessAnalyzer"
  path                 = "/aws-service-role/access-analyzer.amazonaws.com/"
}

resource "aws_iam_role" "tfer--AWSServiceRoleForAmazonGuardDuty" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "guardduty.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  managed_policy_arns  = ["arn:aws:iam::aws:policy/aws-service-role/AmazonGuardDutyServiceRolePolicy"]
  max_session_duration = "3600"
  name                 = "AWSServiceRoleForAmazonGuardDuty"
  path                 = "/aws-service-role/guardduty.amazonaws.com/"
}

resource "aws_iam_role" "tfer--AWSServiceRoleForApplicationAutoScaling_ECSService" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "ecs.application-autoscaling.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  managed_policy_arns  = ["arn:aws:iam::aws:policy/aws-service-role/AWSApplicationAutoscalingECSServicePolicy"]
  max_session_duration = "3600"
  name                 = "AWSServiceRoleForApplicationAutoScaling_ECSService"
  path                 = "/aws-service-role/ecs.application-autoscaling.amazonaws.com/"
}

resource "aws_iam_role" "tfer--AWSServiceRoleForAutoScaling" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "autoscaling.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  description          = "Default Service-Linked Role enables access to AWS Services and Resources used or managed by Auto Scaling"
  managed_policy_arns  = ["arn:aws:iam::aws:policy/aws-service-role/AutoScalingServiceRolePolicy"]
  max_session_duration = "3600"
  name                 = "AWSServiceRoleForAutoScaling"
  path                 = "/aws-service-role/autoscaling.amazonaws.com/"
}

resource "aws_iam_role" "tfer--AWSServiceRoleForCloudFormationStackSetsOrgMember" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "member.org.stacksets.cloudformation.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  description          = "Service linked role for CloudFormation StackSets (Organization Member)"
  managed_policy_arns  = ["arn:aws:iam::aws:policy/aws-service-role/CloudFormationStackSetsOrgMemberServiceRolePolicy"]
  max_session_duration = "3600"
  name                 = "AWSServiceRoleForCloudFormationStackSetsOrgMember"
  path                 = "/aws-service-role/member.org.stacksets.cloudformation.amazonaws.com/"
}

resource "aws_iam_role" "tfer--AWSServiceRoleForCloudFrontLogger" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "logger.cloudfront.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  managed_policy_arns  = ["arn:aws:iam::aws:policy/aws-service-role/AWSCloudFrontLogger"]
  max_session_duration = "3600"
  name                 = "AWSServiceRoleForCloudFrontLogger"
  path                 = "/aws-service-role/logger.cloudfront.amazonaws.com/"
}

resource "aws_iam_role" "tfer--AWSServiceRoleForCloudTrail" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "cloudtrail.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  managed_policy_arns  = ["arn:aws:iam::aws:policy/aws-service-role/CloudTrailServiceRolePolicy"]
  max_session_duration = "3600"
  name                 = "AWSServiceRoleForCloudTrail"
  path                 = "/aws-service-role/cloudtrail.amazonaws.com/"
}

resource "aws_iam_role" "tfer--AWSServiceRoleForComputeOptimizer" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "compute-optimizer.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  managed_policy_arns  = ["arn:aws:iam::aws:policy/aws-service-role/ComputeOptimizerServiceRolePolicy"]
  max_session_duration = "3600"
  name                 = "AWSServiceRoleForComputeOptimizer"
  path                 = "/aws-service-role/compute-optimizer.amazonaws.com/"
}

resource "aws_iam_role" "tfer--AWSServiceRoleForConfig" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "config.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  managed_policy_arns  = ["arn:aws:iam::aws:policy/aws-service-role/AWSConfigServiceRolePolicy"]
  max_session_duration = "3600"
  name                 = "AWSServiceRoleForConfig"
  path                 = "/aws-service-role/config.amazonaws.com/"
}

resource "aws_iam_role" "tfer--AWSServiceRoleForCostOptimizationHub" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "cost-optimization-hub.bcm.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  managed_policy_arns  = ["arn:aws:iam::aws:policy/aws-service-role/CostOptimizationHubServiceRolePolicy"]
  max_session_duration = "3600"
  name                 = "AWSServiceRoleForCostOptimizationHub"
  path                 = "/aws-service-role/cost-optimization-hub.bcm.amazonaws.com/"
}

resource "aws_iam_role" "tfer--AWSServiceRoleForECS" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "ecs.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  description          = "Role to enable Amazon ECS to manage your cluster."
  managed_policy_arns  = ["arn:aws:iam::aws:policy/aws-service-role/AmazonECSServiceRolePolicy"]
  max_session_duration = "3600"
  name                 = "AWSServiceRoleForECS"
  path                 = "/aws-service-role/ecs.amazonaws.com/"
}

resource "aws_iam_role" "tfer--AWSServiceRoleForElasticLoadBalancing" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "elasticloadbalancing.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  description          = "Allows ELB to call AWS services on your behalf."
  managed_policy_arns  = ["arn:aws:iam::aws:policy/aws-service-role/AWSElasticLoadBalancingServiceRolePolicy"]
  max_session_duration = "3600"
  name                 = "AWSServiceRoleForElasticLoadBalancing"
  path                 = "/aws-service-role/elasticloadbalancing.amazonaws.com/"
}

resource "aws_iam_role" "tfer--AWSServiceRoleForIPAM" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "ipam.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  description          = "The Service Linked Role used by AWS IPAM."
  managed_policy_arns  = ["arn:aws:iam::aws:policy/aws-service-role/AWSIPAMServiceRolePolicy"]
  max_session_duration = "3600"
  name                 = "AWSServiceRoleForIPAM"
  path                 = "/aws-service-role/ipam.amazonaws.com/"
}

resource "aws_iam_role" "tfer--AWSServiceRoleForOrganizations" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "organizations.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  description          = "Service-linked role used by AWS Organizations to enable integration of other AWS services with Organizations."
  managed_policy_arns  = ["arn:aws:iam::aws:policy/aws-service-role/AWSOrganizationsServiceTrustPolicy"]
  max_session_duration = "3600"
  name                 = "AWSServiceRoleForOrganizations"
  path                 = "/aws-service-role/organizations.amazonaws.com/"
}

resource "aws_iam_role" "tfer--AWSServiceRoleForSSO" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "sso.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  description          = "Service-linked role used by AWS SSO to manage AWS resources, including IAM roles, policies and SAML IdP on your behalf."
  managed_policy_arns  = ["arn:aws:iam::aws:policy/aws-service-role/AWSSSOServiceRolePolicy"]
  max_session_duration = "3600"
  name                 = "AWSServiceRoleForSSO"
  path                 = "/aws-service-role/sso.amazonaws.com/"
}

resource "aws_iam_role" "tfer--AWSServiceRoleForSecurityHub" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "securityhub.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  managed_policy_arns  = ["arn:aws:iam::aws:policy/aws-service-role/AWSSecurityHubServiceRolePolicy"]
  max_session_duration = "3600"
  name                 = "AWSServiceRoleForSecurityHub"
  path                 = "/aws-service-role/securityhub.amazonaws.com/"
}

resource "aws_iam_role" "tfer--AWSServiceRoleForServiceQuotas" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "servicequotas.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  description          = "A service-linked role is required for Service Quotas to access your service limits."
  managed_policy_arns  = ["arn:aws:iam::aws:policy/aws-service-role/ServiceQuotasServiceRolePolicy"]
  max_session_duration = "3600"
  name                 = "AWSServiceRoleForServiceQuotas"
  path                 = "/aws-service-role/servicequotas.amazonaws.com/"
}

resource "aws_iam_role" "tfer--AWSServiceRoleForSupport" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "support.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  description          = "Enables resource access for AWS to provide billing, administrative and support services"
  managed_policy_arns  = ["arn:aws:iam::aws:policy/aws-service-role/AWSSupportServiceRolePolicy"]
  max_session_duration = "3600"
  name                 = "AWSServiceRoleForSupport"
  path                 = "/aws-service-role/support.amazonaws.com/"
}

resource "aws_iam_role" "tfer--AWSServiceRoleForTrustedAdvisor" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "trustedadvisor.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  description          = "Access for the AWS Trusted Advisor Service to help reduce cost, increase performance, and improve security of your AWS environment."
  managed_policy_arns  = ["arn:aws:iam::aws:policy/aws-service-role/AWSTrustedAdvisorServiceRolePolicy"]
  max_session_duration = "3600"
  name                 = "AWSServiceRoleForTrustedAdvisor"
  path                 = "/aws-service-role/trustedadvisor.amazonaws.com/"
}

resource "aws_iam_role" "tfer--AWSServiceRoleForVPCTransitGateway" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "transitgateway.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  managed_policy_arns  = ["arn:aws:iam::aws:policy/aws-service-role/AWSVPCTransitGatewayServiceRolePolicy"]
  max_session_duration = "3600"
  name                 = "AWSServiceRoleForVPCTransitGateway"
  path                 = "/aws-service-role/transitgateway.amazonaws.com/"
}

resource "aws_iam_role" "tfer--Custom-Authorizer-2-role-spu3uunm" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  managed_policy_arns  = ["arn:aws:iam::230760004579:policy/service-role/AWSLambdaBasicExecutionRole-51c57fad-c26e-44ec-9add-da93ff93f690"]
  max_session_duration = "3600"
  name                 = "Custom-Authorizer-2-role-spu3uunm"
  path                 = "/service-role/"
}

resource "aws_iam_role" "tfer--Custom-Authorizer-role-slw7a55q" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  managed_policy_arns  = ["arn:aws:iam::230760004579:policy/service-role/AWSLambdaBasicExecutionRole-2c568789-b2f5-470b-819f-b58598a6cf62"]
  max_session_duration = "3600"
  name                 = "Custom-Authorizer-role-slw7a55q"
  path                 = "/service-role/"
}

resource "aws_iam_role" "tfer--ECS-ECR-Autoupdate" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  description          = "Allows Lambda functions to call AWS services on your behalf."
  managed_policy_arns  = ["arn:aws:iam::aws:policy/AWSCodeBuildAdminAccess", "arn:aws:iam::aws:policy/AWSCodeCommitFullAccess", "arn:aws:iam::aws:policy/AWSCodeCommitPowerUser", "arn:aws:iam::aws:policy/AdministratorAccess", "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryFullAccess", "arn:aws:iam::aws:policy/AmazonEC2FullAccess", "arn:aws:iam::aws:policy/AmazonECS_FullAccess", "arn:aws:iam::aws:policy/AmazonElasticContainerRegistryPublicFullAccess", "arn:aws:iam::aws:policy/AmazonEventBridgeFullAccess", "arn:aws:iam::aws:policy/CloudWatchEventsFullAccess"]
  max_session_duration = "3600"
  name                 = "ECS-ECR-Autoupdate"
  path                 = "/"
}

resource "aws_iam_role" "tfer--Lambda-EC2-Start-Stop" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  description = "Allows Lambda functions to call AWS services on your behalf."

  inline_policy {
    name   = "EC2-Start-stop"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"ec2:Start*\",\"ec2:Stop*\"],\"Effect\":\"Allow\",\"Resource\":\"*\",\"Sid\":\"VisualEditor0\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/AmazonEC2FullAccess"]
  max_session_duration = "3600"
  name                 = "Lambda-EC2-Start-Stop"
  path                 = "/"
}

resource "aws_iam_role" "tfer--StackSet-CustomControlTow-TransitNetworkEventDeliv-1UIYE8S0BL484" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "events.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "TransitNetworkEventBusDeliveryRolePolicy"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"events:PutEvents\"],\"Effect\":\"Allow\",\"Resource\":\"arn:aws:events:ap-southeast-3:505318306518:event-bus/STNO-EventBridge\"}]}"
  }

  max_session_duration = "3600"
  name                 = "StackSet-CustomControlTow-TransitNetworkEventDeliv-1UIYE8S0BL484"
  path                 = "/"

  tags = {
    AWS_Solutions = "CustomControlTowerStackSet"
  }

  tags_all = {
    AWS_Solutions = "CustomControlTowerStackSet"
  }
}

resource "aws_iam_role" "tfer--StatusPageECSReadOnlyRole" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "AWS": "arn:aws:iam::191922488898:role/service-role/centralised-lambda-ecs-status-role-g9ql289u"
      },
      "Sid": "Statement1"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  managed_policy_arns  = ["arn:aws:iam::aws:policy/AWSLambda_FullAccess", "arn:aws:iam::aws:policy/AmazonECS_FullAccess"]
  max_session_duration = "3600"
  name                 = "StatusPageECSReadOnlyRole"
  path                 = "/"
}

resource "aws_iam_role" "tfer--TransitNetworkExecutionRole-ap-southeast-3" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "AWS": "arn:aws:iam::505318306518:role/TransitNetworkOrchestratorSMLambdaRole-ap-southeast-3"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "TransitNetworkExecutionPolicy"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"ec2:CreateTransitGatewayRoute\",\"ec2:DeleteTransitGatewayRoute\",\"ec2:ModifyTransitGatewayVpcAttachment\",\"ec2:CreateTransitGatewayVpcAttachment\",\"ec2:DeleteTransitGatewayVpcAttachment\",\"ec2:CreateRoute\",\"ec2:DeleteRoute\",\"ec2:CreateTags\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:ec2:ap-southeast-3:230760004579:transit-gateway-route-table/*\",\"arn:aws:ec2:ap-southeast-3:230760004579:transit-gateway-attachment/*\",\"arn:aws:ec2:ap-southeast-3:230760004579:vpc/*\",\"arn:aws:ec2:ap-southeast-3:230760004579:subnet/*\",\"arn:aws:ec2:ap-southeast-3:230760004579:route-table/*\",\"arn:aws:ec2:ap-southeast-3:505318306518:transit-gateway/*\"]},{\"Action\":[\"ec2:CreateRoute\",\"ec2:DeleteRoute\",\"ec2:CreateTags\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:ec2:ap-southeast-3:230760004579:vpc/*\",\"arn:aws:ec2:ap-southeast-3:230760004579:subnet/*\",\"arn:aws:ec2:ap-southeast-3:230760004579:route-table/*\"]},{\"Action\":[\"ec2:DescribeTransitGatewayVpcAttachments\",\"ec2:DescribeTransitGatewayAttachments\",\"ec2:DescribeTransitGatewayRouteTables\",\"ec2:DescribeVpcs\",\"ec2:DescribeRegions\",\"ec2:DescribeSubnets\",\"ec2:DescribeRouteTables\"],\"Effect\":\"Allow\",\"Resource\":\"*\"},{\"Action\":[\"ram:GetResourceShareInvitations\"],\"Effect\":\"Allow\",\"Resource\":\"*\"},{\"Action\":[\"ram:AcceptResourceShareInvitation\"],\"Effect\":\"Allow\",\"Resource\":\"arn:aws:ram:ap-southeast-3:505318306518:resource-share-invitation/*\"}]}"
  }

  max_session_duration = "3600"
  name                 = "TransitNetworkExecutionRole-ap-southeast-3"
  path                 = "/"

  tags = {
    AWS_Solutions = "CustomControlTowerStackSet"
  }

  tags_all = {
    AWS_Solutions = "CustomControlTowerStackSet"
  }
}

resource "aws_iam_role" "tfer--VA2PT-Read-only-access" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Condition": {},
      "Effect": "Allow",
      "Principal": {
        "AWS": "arn:aws:iam::851425690660:root"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "ec2-Describe-Instances"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":\"ec2:DescribeInstances\",\"Effect\":\"Allow\",\"Resource\":\"*\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/AWSBillingReadOnlyAccess", "arn:aws:iam::aws:policy/ReadOnlyAccess"]
  max_session_duration = "3600"
  name                 = "VA2PT-Read-only-access"
  path                 = "/"
}

resource "aws_iam_role" "tfer--aws-controltower-AdministratorExecutionRole" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "AWS": "arn:aws:iam::962410281208:role/aws-controltower-AuditAdministratorRole"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  managed_policy_arns  = ["arn:aws:iam::aws:policy/AdministratorAccess"]
  max_session_duration = "3600"
  name                 = "aws-controltower-AdministratorExecutionRole"
  path                 = "/"
}

resource "aws_iam_role" "tfer--aws-controltower-ConfigRecorderRole" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "config.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  managed_policy_arns  = ["arn:aws:iam::aws:policy/ReadOnlyAccess", "arn:aws:iam::aws:policy/service-role/AWS_ConfigRole"]
  max_session_duration = "3600"
  name                 = "aws-controltower-ConfigRecorderRole"
  path                 = "/"
}

resource "aws_iam_role" "tfer--aws-controltower-ForwardSnsNotificationRole" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "sns"
    policy = "{\"Statement\":[{\"Action\":[\"sns:publish\"],\"Effect\":\"Allow\",\"Resource\":\"arn:aws:sns:*:962410281208:aws-controltower-AggregateSecurityNotifications\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "aws-controltower-ForwardSnsNotificationRole"
  path                 = "/"
}

resource "aws_iam_role" "tfer--aws-controltower-ReadOnlyExecutionRole" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "AWS": "arn:aws:iam::962410281208:role/aws-controltower-AuditReadOnlyRole"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  managed_policy_arns  = ["arn:aws:iam::aws:policy/ReadOnlyAccess"]
  max_session_duration = "3600"
  name                 = "aws-controltower-ReadOnlyExecutionRole"
  path                 = "/"
}

resource "aws_iam_role" "tfer--bitbucket-build-role" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "codebuild.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "code-star"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":\"codestar-connections:UseConnection\",\"Effect\":\"Allow\",\"Resource\":\"arn:aws:codeconnections:ap-southeast-1:230760004579:connection/f19bdcfa-07b9-43da-9581-1e57bc407209\"}]}"
  }

  inline_policy {
    name   = "ecr-push"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"ecr:GetAuthorizationToken\"],\"Effect\":\"Allow\",\"Resource\":\"*\"},{\"Action\":[\"ecr:BatchCheckLayerAvailability\",\"ecr:CompleteLayerUpload\",\"ecr:GetDownloadUrlForLayer\",\"ecr:InitiateLayerUpload\",\"ecr:PutImage\",\"ecr:UploadLayerPart\"],\"Effect\":\"Allow\",\"Resource\":\"arn:aws:ecr:ap-southeast-3:230760004579:repository/*\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::230760004579:policy/service-role/CodeBuildBasePolicy-bitbucket-build-role-ap-southeast-1", "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryFullAccess", "arn:aws:iam::aws:policy/AmazonECS_FullAccess", "arn:aws:iam::aws:policy/AmazonS3FullAccess", "arn:aws:iam::aws:policy/CloudFrontFullAccess", "arn:aws:iam::aws:policy/CloudWatchFullAccess"]
  max_session_duration = "3600"
  name                 = "bitbucket-build-role"
  path                 = "/service-role/"
}

resource "aws_iam_role" "tfer--cdk-accel-cfn-exec-role-230760004579-ap-northeast-1" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "cloudformation.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  managed_policy_arns  = ["arn:aws:iam::aws:policy/AdministratorAccess"]
  max_session_duration = "3600"
  name                 = "cdk-accel-cfn-exec-role-230760004579-ap-northeast-1"
  path                 = "/"

  tags = {
    Accelerator = "AWSAccelerator"
  }

  tags_all = {
    Accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--cdk-accel-cfn-exec-role-230760004579-ap-south-1" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "cloudformation.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  managed_policy_arns  = ["arn:aws:iam::aws:policy/AdministratorAccess"]
  max_session_duration = "3600"
  name                 = "cdk-accel-cfn-exec-role-230760004579-ap-south-1"
  path                 = "/"

  tags = {
    Accel-P     = "AWSAccelerator"
    Accelerator = "AWSAccelerator"
  }

  tags_all = {
    Accel-P     = "AWSAccelerator"
    Accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--cdk-accel-cfn-exec-role-230760004579-ap-southeast-1" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "cloudformation.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  managed_policy_arns  = ["arn:aws:iam::aws:policy/AdministratorAccess"]
  max_session_duration = "3600"
  name                 = "cdk-accel-cfn-exec-role-230760004579-ap-southeast-1"
  path                 = "/"

  tags = {
    Accel-P     = "AWSAccelerator"
    Accelerator = "AWSAccelerator"
  }

  tags_all = {
    Accel-P     = "AWSAccelerator"
    Accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--cdk-accel-cfn-exec-role-230760004579-ap-southeast-2" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "cloudformation.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  managed_policy_arns  = ["arn:aws:iam::aws:policy/AdministratorAccess"]
  max_session_duration = "3600"
  name                 = "cdk-accel-cfn-exec-role-230760004579-ap-southeast-2"
  path                 = "/"

  tags = {
    Accel-P     = "AWSAccelerator"
    Accelerator = "AWSAccelerator"
  }

  tags_all = {
    Accel-P     = "AWSAccelerator"
    Accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--cdk-accel-cfn-exec-role-230760004579-ap-southeast-3" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "cloudformation.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  managed_policy_arns  = ["arn:aws:iam::aws:policy/AdministratorAccess"]
  max_session_duration = "3600"
  name                 = "cdk-accel-cfn-exec-role-230760004579-ap-southeast-3"
  path                 = "/"

  tags = {
    Accel-P     = "AWSAccelerator"
    Accelerator = "AWSAccelerator"
  }

  tags_all = {
    Accel-P     = "AWSAccelerator"
    Accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--cdk-accel-cfn-exec-role-230760004579-eu-central-1" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "cloudformation.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  managed_policy_arns  = ["arn:aws:iam::aws:policy/AdministratorAccess"]
  max_session_duration = "3600"
  name                 = "cdk-accel-cfn-exec-role-230760004579-eu-central-1"
  path                 = "/"

  tags = {
    accel-p     = "AWSAccelerator"
    accelerator = "AWSAccelerator"
  }

  tags_all = {
    accel-p     = "AWSAccelerator"
    accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--cdk-accel-cfn-exec-role-230760004579-us-east-2" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "cloudformation.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  managed_policy_arns  = ["arn:aws:iam::aws:policy/AdministratorAccess"]
  max_session_duration = "3600"
  name                 = "cdk-accel-cfn-exec-role-230760004579-us-east-2"
  path                 = "/"

  tags = {
    Accel-P     = "AWSAccelerator"
    Accelerator = "AWSAccelerator"
  }

  tags_all = {
    Accel-P     = "AWSAccelerator"
    Accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--cdk-accel-deploy-role-230760004579-ap-northeast-1" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "AWS": "arn:aws:iam::856463869815:root"
      }
    },
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "AWS": "arn:aws:iam::230760004579:role/AWSControlTowerExecution"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "PipelineCrossAccountArtifactsKey6069D325"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"kms:Decrypt\",\"kms:DescribeKey\",\"kms:Encrypt\",\"kms:ReEncrypt*\",\"kms:GenerateDataKey*\"],\"Condition\":{\"StringEquals\":{\"kms:ViaService\":\"s3.ap-northeast-1.amazonaws.com\"}},\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:kms:*:856463869815:*\"],\"Sid\":\"PipelineCrossAccountArtifactsKey\"}]}"
  }

  inline_policy {
    name   = "default"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"cloudformation:CreateChangeSet\",\"cloudformation:DeleteChangeSet\",\"cloudformation:DescribeChangeSet\",\"cloudformation:DescribeStacks\",\"cloudformation:ExecuteChangeSet\",\"cloudformation:CreateStack\",\"cloudformation:UpdateStack\"],\"Effect\":\"Allow\",\"Resource\":\"*\",\"Sid\":\"CloudFormationPermissions\"},{\"Action\":[\"s3:GetObject*\",\"s3:GetBucket*\",\"s3:List*\",\"s3:Abort*\",\"s3:DeleteObject*\",\"s3:PutObject*\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:s3:::cdk-accel-assets-856463869815-ap-northeast-1\",\"arn:aws:s3:::cdk-accel-assets-856463869815-ap-northeast-1/*\"],\"Sid\":\"PipelineCrossAccountArtifactsBucket\"},{\"Action\":\"iam:PassRole\",\"Effect\":\"Allow\",\"Resource\":\"arn:aws:iam::230760004579:role/cdk-accel-cfn-exec-role-230760004579-ap-northeast-1\",\"Sid\":\"CliPermissions\"},{\"Action\":[\"cloudformation:DescribeStackEvents\",\"cloudformation:GetTemplate\",\"cloudformation:DeleteStack\",\"cloudformation:UpdateTerminationProtection\",\"sts:GetCallerIdentity\"],\"Effect\":\"Allow\",\"Resource\":\"*\",\"Sid\":\"CfnPermissions\"},{\"Action\":[\"s3:GetObject*\",\"s3:GetBucket*\",\"s3:List*\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:s3:::cdk-accel-assets-856463869815-ap-northeast-1\",\"arn:aws:s3:::cdk-accel-assets-856463869815-ap-northeast-1/*\"],\"Sid\":\"CliStagingBucket\"},{\"Action\":\"ssm:GetParameter\",\"Effect\":\"Allow\",\"Resource\":\"arn:aws:ssm:ap-northeast-1:230760004579:parameter/cdk-bootstrap/accel/version\",\"Sid\":\"ReadVersion\"}]}"
  }

  max_session_duration = "3600"
  name                 = "cdk-accel-deploy-role-230760004579-ap-northeast-1"
  path                 = "/"

  tags = {
    Accelerator = "AWSAccelerator"
  }

  tags_all = {
    Accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--cdk-accel-deploy-role-230760004579-ap-south-1" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "AWS": "arn:aws:iam::856463869815:root"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "PipelineCrossAccountArtifactsKey6069D325"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"kms:Decrypt\",\"kms:DescribeKey\",\"kms:Encrypt\",\"kms:ReEncrypt*\",\"kms:GenerateDataKey*\"],\"Condition\":{\"StringEquals\":{\"kms:ViaService\":\"s3.ap-south-1.amazonaws.com\"}},\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:kms:*:856463869815:*\"],\"Sid\":\"PipelineCrossAccountArtifactsKey\"}]}"
  }

  inline_policy {
    name   = "default"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"cloudformation:CreateChangeSet\",\"cloudformation:DeleteChangeSet\",\"cloudformation:DescribeChangeSet\",\"cloudformation:DescribeStacks\",\"cloudformation:ExecuteChangeSet\",\"cloudformation:CreateStack\",\"cloudformation:UpdateStack\"],\"Effect\":\"Allow\",\"Resource\":\"*\",\"Sid\":\"CloudFormationPermissions\"},{\"Action\":[\"s3:GetObject*\",\"s3:GetBucket*\",\"s3:List*\",\"s3:Abort*\",\"s3:DeleteObject*\",\"s3:PutObject*\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:s3:::cdk-accel-assets-856463869815-ap-south-1\",\"arn:aws:s3:::cdk-accel-assets-856463869815-ap-south-1/*\"],\"Sid\":\"PipelineCrossAccountArtifactsBucket\"},{\"Action\":\"iam:PassRole\",\"Effect\":\"Allow\",\"Resource\":\"arn:aws:iam::230760004579:role/cdk-accel-cfn-exec-role-230760004579-ap-south-1\",\"Sid\":\"CliPermissions\"},{\"Action\":[\"cloudformation:DescribeStackEvents\",\"cloudformation:GetTemplate\",\"cloudformation:DeleteStack\",\"cloudformation:UpdateTerminationProtection\",\"sts:GetCallerIdentity\"],\"Effect\":\"Allow\",\"Resource\":\"*\",\"Sid\":\"CfnPermissions\"},{\"Action\":[\"s3:GetObject*\",\"s3:GetBucket*\",\"s3:List*\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:s3:::cdk-accel-assets-856463869815-ap-south-1\",\"arn:aws:s3:::cdk-accel-assets-856463869815-ap-south-1/*\"],\"Sid\":\"CliStagingBucket\"},{\"Action\":\"ssm:GetParameter\",\"Effect\":\"Allow\",\"Resource\":\"arn:aws:ssm:ap-south-1:230760004579:parameter/cdk-bootstrap/accel/version\",\"Sid\":\"ReadVersion\"}]}"
  }

  max_session_duration = "3600"
  name                 = "cdk-accel-deploy-role-230760004579-ap-south-1"
  path                 = "/"

  tags = {
    Accel-P     = "AWSAccelerator"
    Accelerator = "AWSAccelerator"
  }

  tags_all = {
    Accel-P     = "AWSAccelerator"
    Accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--cdk-accel-deploy-role-230760004579-ap-southeast-1" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "AWS": "arn:aws:iam::856463869815:root"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "PipelineCrossAccountArtifactsKey6069D325"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"kms:Decrypt\",\"kms:DescribeKey\",\"kms:Encrypt\",\"kms:ReEncrypt*\",\"kms:GenerateDataKey*\"],\"Condition\":{\"StringEquals\":{\"kms:ViaService\":\"s3.ap-southeast-1.amazonaws.com\"}},\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:kms:*:856463869815:*\"],\"Sid\":\"PipelineCrossAccountArtifactsKey\"}]}"
  }

  inline_policy {
    name   = "default"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"cloudformation:CreateChangeSet\",\"cloudformation:DeleteChangeSet\",\"cloudformation:DescribeChangeSet\",\"cloudformation:DescribeStacks\",\"cloudformation:ExecuteChangeSet\",\"cloudformation:CreateStack\",\"cloudformation:UpdateStack\"],\"Effect\":\"Allow\",\"Resource\":\"*\",\"Sid\":\"CloudFormationPermissions\"},{\"Action\":[\"s3:GetObject*\",\"s3:GetBucket*\",\"s3:List*\",\"s3:Abort*\",\"s3:DeleteObject*\",\"s3:PutObject*\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:s3:::cdk-accel-assets-856463869815-ap-southeast-1\",\"arn:aws:s3:::cdk-accel-assets-856463869815-ap-southeast-1/*\"],\"Sid\":\"PipelineCrossAccountArtifactsBucket\"},{\"Action\":\"iam:PassRole\",\"Effect\":\"Allow\",\"Resource\":\"arn:aws:iam::230760004579:role/cdk-accel-cfn-exec-role-230760004579-ap-southeast-1\",\"Sid\":\"CliPermissions\"},{\"Action\":[\"cloudformation:DescribeStackEvents\",\"cloudformation:GetTemplate\",\"cloudformation:DeleteStack\",\"cloudformation:UpdateTerminationProtection\",\"sts:GetCallerIdentity\"],\"Effect\":\"Allow\",\"Resource\":\"*\",\"Sid\":\"CfnPermissions\"},{\"Action\":[\"s3:GetObject*\",\"s3:GetBucket*\",\"s3:List*\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:s3:::cdk-accel-assets-856463869815-ap-southeast-1\",\"arn:aws:s3:::cdk-accel-assets-856463869815-ap-southeast-1/*\"],\"Sid\":\"CliStagingBucket\"},{\"Action\":\"ssm:GetParameter\",\"Effect\":\"Allow\",\"Resource\":\"arn:aws:ssm:ap-southeast-1:230760004579:parameter/cdk-bootstrap/accel/version\",\"Sid\":\"ReadVersion\"}]}"
  }

  max_session_duration = "3600"
  name                 = "cdk-accel-deploy-role-230760004579-ap-southeast-1"
  path                 = "/"

  tags = {
    Accel-P     = "AWSAccelerator"
    Accelerator = "AWSAccelerator"
  }

  tags_all = {
    Accel-P     = "AWSAccelerator"
    Accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--cdk-accel-deploy-role-230760004579-ap-southeast-2" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "AWS": "arn:aws:iam::856463869815:root"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "PipelineCrossAccountArtifactsKey6069D325"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"kms:Decrypt\",\"kms:DescribeKey\",\"kms:Encrypt\",\"kms:ReEncrypt*\",\"kms:GenerateDataKey*\"],\"Condition\":{\"StringEquals\":{\"kms:ViaService\":\"s3.ap-southeast-2.amazonaws.com\"}},\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:kms:*:856463869815:*\"],\"Sid\":\"PipelineCrossAccountArtifactsKey\"}]}"
  }

  inline_policy {
    name   = "default"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"cloudformation:CreateChangeSet\",\"cloudformation:DeleteChangeSet\",\"cloudformation:DescribeChangeSet\",\"cloudformation:DescribeStacks\",\"cloudformation:ExecuteChangeSet\",\"cloudformation:CreateStack\",\"cloudformation:UpdateStack\"],\"Effect\":\"Allow\",\"Resource\":\"*\",\"Sid\":\"CloudFormationPermissions\"},{\"Action\":[\"s3:GetObject*\",\"s3:GetBucket*\",\"s3:List*\",\"s3:Abort*\",\"s3:DeleteObject*\",\"s3:PutObject*\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:s3:::cdk-accel-assets-856463869815-ap-southeast-2\",\"arn:aws:s3:::cdk-accel-assets-856463869815-ap-southeast-2/*\"],\"Sid\":\"PipelineCrossAccountArtifactsBucket\"},{\"Action\":\"iam:PassRole\",\"Effect\":\"Allow\",\"Resource\":\"arn:aws:iam::230760004579:role/cdk-accel-cfn-exec-role-230760004579-ap-southeast-2\",\"Sid\":\"CliPermissions\"},{\"Action\":[\"cloudformation:DescribeStackEvents\",\"cloudformation:GetTemplate\",\"cloudformation:DeleteStack\",\"cloudformation:UpdateTerminationProtection\",\"sts:GetCallerIdentity\"],\"Effect\":\"Allow\",\"Resource\":\"*\",\"Sid\":\"CfnPermissions\"},{\"Action\":[\"s3:GetObject*\",\"s3:GetBucket*\",\"s3:List*\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:s3:::cdk-accel-assets-856463869815-ap-southeast-2\",\"arn:aws:s3:::cdk-accel-assets-856463869815-ap-southeast-2/*\"],\"Sid\":\"CliStagingBucket\"},{\"Action\":\"ssm:GetParameter\",\"Effect\":\"Allow\",\"Resource\":\"arn:aws:ssm:ap-southeast-2:230760004579:parameter/cdk-bootstrap/accel/version\",\"Sid\":\"ReadVersion\"}]}"
  }

  max_session_duration = "3600"
  name                 = "cdk-accel-deploy-role-230760004579-ap-southeast-2"
  path                 = "/"

  tags = {
    Accel-P     = "AWSAccelerator"
    Accelerator = "AWSAccelerator"
  }

  tags_all = {
    Accel-P     = "AWSAccelerator"
    Accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--cdk-accel-deploy-role-230760004579-ap-southeast-3" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "AWS": "arn:aws:iam::856463869815:root"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "PipelineCrossAccountArtifactsKey6069D325"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"kms:Decrypt\",\"kms:DescribeKey\",\"kms:Encrypt\",\"kms:ReEncrypt*\",\"kms:GenerateDataKey*\"],\"Condition\":{\"StringEquals\":{\"kms:ViaService\":\"s3.ap-southeast-3.amazonaws.com\"}},\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:kms:*:856463869815:*\"],\"Sid\":\"PipelineCrossAccountArtifactsKey\"}]}"
  }

  inline_policy {
    name   = "default"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"cloudformation:CreateChangeSet\",\"cloudformation:DeleteChangeSet\",\"cloudformation:DescribeChangeSet\",\"cloudformation:DescribeStacks\",\"cloudformation:ExecuteChangeSet\",\"cloudformation:CreateStack\",\"cloudformation:UpdateStack\"],\"Effect\":\"Allow\",\"Resource\":\"*\",\"Sid\":\"CloudFormationPermissions\"},{\"Action\":[\"s3:GetObject*\",\"s3:GetBucket*\",\"s3:List*\",\"s3:Abort*\",\"s3:DeleteObject*\",\"s3:PutObject*\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:s3:::cdk-accel-assets-856463869815-ap-southeast-3\",\"arn:aws:s3:::cdk-accel-assets-856463869815-ap-southeast-3/*\"],\"Sid\":\"PipelineCrossAccountArtifactsBucket\"},{\"Action\":\"iam:PassRole\",\"Effect\":\"Allow\",\"Resource\":\"arn:aws:iam::230760004579:role/cdk-accel-cfn-exec-role-230760004579-ap-southeast-3\",\"Sid\":\"CliPermissions\"},{\"Action\":[\"cloudformation:DescribeStackEvents\",\"cloudformation:GetTemplate\",\"cloudformation:DeleteStack\",\"cloudformation:UpdateTerminationProtection\",\"sts:GetCallerIdentity\"],\"Effect\":\"Allow\",\"Resource\":\"*\",\"Sid\":\"CfnPermissions\"},{\"Action\":[\"s3:GetObject*\",\"s3:GetBucket*\",\"s3:List*\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:s3:::cdk-accel-assets-856463869815-ap-southeast-3\",\"arn:aws:s3:::cdk-accel-assets-856463869815-ap-southeast-3/*\"],\"Sid\":\"CliStagingBucket\"},{\"Action\":\"ssm:GetParameter\",\"Effect\":\"Allow\",\"Resource\":\"arn:aws:ssm:ap-southeast-3:230760004579:parameter/cdk-bootstrap/accel/version\",\"Sid\":\"ReadVersion\"}]}"
  }

  max_session_duration = "3600"
  name                 = "cdk-accel-deploy-role-230760004579-ap-southeast-3"
  path                 = "/"

  tags = {
    Accel-P     = "AWSAccelerator"
    Accelerator = "AWSAccelerator"
  }

  tags_all = {
    Accel-P     = "AWSAccelerator"
    Accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--cdk-accel-deploy-role-230760004579-eu-central-1" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "AWS": "arn:aws:iam::856463869815:root"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "PipelineCrossAccountArtifactsKey6069D325"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"kms:Decrypt\",\"kms:DescribeKey\",\"kms:Encrypt\",\"kms:ReEncrypt*\",\"kms:GenerateDataKey*\"],\"Condition\":{\"StringEquals\":{\"kms:ViaService\":\"s3.eu-central-1.amazonaws.com\"}},\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:kms:*:856463869815:*\"],\"Sid\":\"PipelineCrossAccountArtifactsKey\"}]}"
  }

  inline_policy {
    name   = "default"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"cloudformation:CreateChangeSet\",\"cloudformation:DeleteChangeSet\",\"cloudformation:DescribeChangeSet\",\"cloudformation:DescribeStacks\",\"cloudformation:ExecuteChangeSet\",\"cloudformation:CreateStack\",\"cloudformation:UpdateStack\"],\"Effect\":\"Allow\",\"Resource\":\"*\",\"Sid\":\"CloudFormationPermissions\"},{\"Action\":[\"s3:GetObject*\",\"s3:GetBucket*\",\"s3:List*\",\"s3:Abort*\",\"s3:DeleteObject*\",\"s3:PutObject*\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:s3:::cdk-accel-assets-856463869815-eu-central-1\",\"arn:aws:s3:::cdk-accel-assets-856463869815-eu-central-1/*\"],\"Sid\":\"PipelineCrossAccountArtifactsBucket\"},{\"Action\":\"iam:PassRole\",\"Effect\":\"Allow\",\"Resource\":\"arn:aws:iam::230760004579:role/cdk-accel-cfn-exec-role-230760004579-eu-central-1\",\"Sid\":\"CliPermissions\"},{\"Action\":[\"cloudformation:DescribeStackEvents\",\"cloudformation:GetTemplate\",\"cloudformation:DeleteStack\",\"cloudformation:UpdateTerminationProtection\",\"sts:GetCallerIdentity\"],\"Effect\":\"Allow\",\"Resource\":\"*\",\"Sid\":\"CfnPermissions\"},{\"Action\":[\"s3:GetObject*\",\"s3:GetBucket*\",\"s3:List*\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:s3:::cdk-accel-assets-856463869815-eu-central-1\",\"arn:aws:s3:::cdk-accel-assets-856463869815-eu-central-1/*\"],\"Sid\":\"CliStagingBucket\"},{\"Action\":\"ssm:GetParameter\",\"Effect\":\"Allow\",\"Resource\":\"arn:aws:ssm:eu-central-1:230760004579:parameter/cdk-bootstrap/accel/version\",\"Sid\":\"ReadVersion\"}]}"
  }

  max_session_duration = "3600"
  name                 = "cdk-accel-deploy-role-230760004579-eu-central-1"
  path                 = "/"

  tags = {
    accel-p     = "AWSAccelerator"
    accelerator = "AWSAccelerator"
  }

  tags_all = {
    accel-p     = "AWSAccelerator"
    accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--cdk-accel-deploy-role-230760004579-us-east-2" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "AWS": "arn:aws:iam::856463869815:root"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "PipelineCrossAccountArtifactsKey6069D325"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"kms:Decrypt\",\"kms:DescribeKey\",\"kms:Encrypt\",\"kms:ReEncrypt*\",\"kms:GenerateDataKey*\"],\"Condition\":{\"StringEquals\":{\"kms:ViaService\":\"s3.us-east-2.amazonaws.com\"}},\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:kms:*:856463869815:*\"],\"Sid\":\"PipelineCrossAccountArtifactsKey\"}]}"
  }

  inline_policy {
    name   = "default"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"cloudformation:CreateChangeSet\",\"cloudformation:DeleteChangeSet\",\"cloudformation:DescribeChangeSet\",\"cloudformation:DescribeStacks\",\"cloudformation:ExecuteChangeSet\",\"cloudformation:CreateStack\",\"cloudformation:UpdateStack\"],\"Effect\":\"Allow\",\"Resource\":\"*\",\"Sid\":\"CloudFormationPermissions\"},{\"Action\":[\"s3:GetObject*\",\"s3:GetBucket*\",\"s3:List*\",\"s3:Abort*\",\"s3:DeleteObject*\",\"s3:PutObject*\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:s3:::cdk-accel-assets-856463869815-us-east-2\",\"arn:aws:s3:::cdk-accel-assets-856463869815-us-east-2/*\"],\"Sid\":\"PipelineCrossAccountArtifactsBucket\"},{\"Action\":\"iam:PassRole\",\"Effect\":\"Allow\",\"Resource\":\"arn:aws:iam::230760004579:role/cdk-accel-cfn-exec-role-230760004579-us-east-2\",\"Sid\":\"CliPermissions\"},{\"Action\":[\"cloudformation:DescribeStackEvents\",\"cloudformation:GetTemplate\",\"cloudformation:DeleteStack\",\"cloudformation:UpdateTerminationProtection\",\"sts:GetCallerIdentity\"],\"Effect\":\"Allow\",\"Resource\":\"*\",\"Sid\":\"CfnPermissions\"},{\"Action\":[\"s3:GetObject*\",\"s3:GetBucket*\",\"s3:List*\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:s3:::cdk-accel-assets-856463869815-us-east-2\",\"arn:aws:s3:::cdk-accel-assets-856463869815-us-east-2/*\"],\"Sid\":\"CliStagingBucket\"},{\"Action\":\"ssm:GetParameter\",\"Effect\":\"Allow\",\"Resource\":\"arn:aws:ssm:us-east-2:230760004579:parameter/cdk-bootstrap/accel/version\",\"Sid\":\"ReadVersion\"}]}"
  }

  max_session_duration = "3600"
  name                 = "cdk-accel-deploy-role-230760004579-us-east-2"
  path                 = "/"

  tags = {
    Accel-P     = "AWSAccelerator"
    Accelerator = "AWSAccelerator"
  }

  tags_all = {
    Accel-P     = "AWSAccelerator"
    Accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--cdk-accel-file-publishing-role-230760004579-ap-northeast-1" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "AWS": "arn:aws:iam::856463869815:root"
      }
    },
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "AWS": "arn:aws:iam::230760004579:role/AWSControlTowerExecution"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "cdk-accel-file-publishing-role-default-policy-230760004579-ap-northeast-1"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"s3:GetObject*\",\"s3:GetBucket*\",\"s3:GetEncryptionConfiguration\",\"s3:List*\",\"s3:DeleteObject*\",\"s3:PutObject*\",\"s3:Abort*\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:s3:::cdk-accel-assets-856463869815-ap-northeast-1\",\"arn:aws:s3:::cdk-accel-assets-856463869815-ap-northeast-1/*\"]},{\"Action\":[\"kms:Decrypt\",\"kms:DescribeKey\",\"kms:Encrypt\",\"kms:ReEncrypt*\",\"kms:GenerateDataKey*\"],\"Effect\":\"Allow\",\"Resource\":\"*\"}]}"
  }

  max_session_duration = "3600"
  name                 = "cdk-accel-file-publishing-role-230760004579-ap-northeast-1"
  path                 = "/"

  tags = {
    Accelerator = "AWSAccelerator"
  }

  tags_all = {
    Accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--cdk-accel-file-publishing-role-230760004579-ap-south-1" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "AWS": "arn:aws:iam::856463869815:root"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "cdk-accel-file-publishing-role-default-policy-230760004579-ap-south-1"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"s3:GetObject*\",\"s3:GetBucket*\",\"s3:GetEncryptionConfiguration\",\"s3:List*\",\"s3:DeleteObject*\",\"s3:PutObject*\",\"s3:Abort*\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:s3:::cdk-accel-assets-856463869815-ap-south-1\",\"arn:aws:s3:::cdk-accel-assets-856463869815-ap-south-1/*\"]},{\"Action\":[\"kms:Decrypt\",\"kms:DescribeKey\",\"kms:Encrypt\",\"kms:ReEncrypt*\",\"kms:GenerateDataKey*\"],\"Effect\":\"Allow\",\"Resource\":\"*\"}]}"
  }

  max_session_duration = "3600"
  name                 = "cdk-accel-file-publishing-role-230760004579-ap-south-1"
  path                 = "/"

  tags = {
    Accel-P     = "AWSAccelerator"
    Accelerator = "AWSAccelerator"
  }

  tags_all = {
    Accel-P     = "AWSAccelerator"
    Accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--cdk-accel-file-publishing-role-230760004579-ap-southeast-1" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "AWS": "arn:aws:iam::856463869815:root"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "cdk-accel-file-publishing-role-default-policy-230760004579-ap-southeast-1"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"s3:GetObject*\",\"s3:GetBucket*\",\"s3:GetEncryptionConfiguration\",\"s3:List*\",\"s3:DeleteObject*\",\"s3:PutObject*\",\"s3:Abort*\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:s3:::cdk-accel-assets-856463869815-ap-southeast-1\",\"arn:aws:s3:::cdk-accel-assets-856463869815-ap-southeast-1/*\"]},{\"Action\":[\"kms:Decrypt\",\"kms:DescribeKey\",\"kms:Encrypt\",\"kms:ReEncrypt*\",\"kms:GenerateDataKey*\"],\"Effect\":\"Allow\",\"Resource\":\"*\"}]}"
  }

  max_session_duration = "3600"
  name                 = "cdk-accel-file-publishing-role-230760004579-ap-southeast-1"
  path                 = "/"

  tags = {
    Accel-P     = "AWSAccelerator"
    Accelerator = "AWSAccelerator"
  }

  tags_all = {
    Accel-P     = "AWSAccelerator"
    Accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--cdk-accel-file-publishing-role-230760004579-ap-southeast-2" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "AWS": "arn:aws:iam::856463869815:root"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "cdk-accel-file-publishing-role-default-policy-230760004579-ap-southeast-2"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"s3:GetObject*\",\"s3:GetBucket*\",\"s3:GetEncryptionConfiguration\",\"s3:List*\",\"s3:DeleteObject*\",\"s3:PutObject*\",\"s3:Abort*\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:s3:::cdk-accel-assets-856463869815-ap-southeast-2\",\"arn:aws:s3:::cdk-accel-assets-856463869815-ap-southeast-2/*\"]},{\"Action\":[\"kms:Decrypt\",\"kms:DescribeKey\",\"kms:Encrypt\",\"kms:ReEncrypt*\",\"kms:GenerateDataKey*\"],\"Effect\":\"Allow\",\"Resource\":\"*\"}]}"
  }

  max_session_duration = "3600"
  name                 = "cdk-accel-file-publishing-role-230760004579-ap-southeast-2"
  path                 = "/"

  tags = {
    Accel-P     = "AWSAccelerator"
    Accelerator = "AWSAccelerator"
  }

  tags_all = {
    Accel-P     = "AWSAccelerator"
    Accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--cdk-accel-file-publishing-role-230760004579-ap-southeast-3" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "AWS": "arn:aws:iam::856463869815:root"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "cdk-accel-file-publishing-role-default-policy-230760004579-ap-southeast-3"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"s3:GetObject*\",\"s3:GetBucket*\",\"s3:GetEncryptionConfiguration\",\"s3:List*\",\"s3:DeleteObject*\",\"s3:PutObject*\",\"s3:Abort*\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:s3:::cdk-accel-assets-856463869815-ap-southeast-3\",\"arn:aws:s3:::cdk-accel-assets-856463869815-ap-southeast-3/*\"]},{\"Action\":[\"kms:Decrypt\",\"kms:DescribeKey\",\"kms:Encrypt\",\"kms:ReEncrypt*\",\"kms:GenerateDataKey*\"],\"Effect\":\"Allow\",\"Resource\":\"*\"}]}"
  }

  max_session_duration = "3600"
  name                 = "cdk-accel-file-publishing-role-230760004579-ap-southeast-3"
  path                 = "/"

  tags = {
    Accel-P     = "AWSAccelerator"
    Accelerator = "AWSAccelerator"
  }

  tags_all = {
    Accel-P     = "AWSAccelerator"
    Accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--cdk-accel-file-publishing-role-230760004579-eu-central-1" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "AWS": "arn:aws:iam::856463869815:root"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "cdk-accel-file-publishing-role-default-policy-230760004579-eu-central-1"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"s3:GetObject*\",\"s3:GetBucket*\",\"s3:GetEncryptionConfiguration\",\"s3:List*\",\"s3:DeleteObject*\",\"s3:PutObject*\",\"s3:Abort*\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:s3:::cdk-accel-assets-856463869815-eu-central-1\",\"arn:aws:s3:::cdk-accel-assets-856463869815-eu-central-1/*\"]},{\"Action\":[\"kms:Decrypt\",\"kms:DescribeKey\",\"kms:Encrypt\",\"kms:ReEncrypt*\",\"kms:GenerateDataKey*\"],\"Effect\":\"Allow\",\"Resource\":\"*\"}]}"
  }

  max_session_duration = "3600"
  name                 = "cdk-accel-file-publishing-role-230760004579-eu-central-1"
  path                 = "/"

  tags = {
    accel-p     = "AWSAccelerator"
    accelerator = "AWSAccelerator"
  }

  tags_all = {
    accel-p     = "AWSAccelerator"
    accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--cdk-accel-file-publishing-role-230760004579-us-east-2" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "AWS": "arn:aws:iam::856463869815:root"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "cdk-accel-file-publishing-role-default-policy-230760004579-us-east-2"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"s3:GetObject*\",\"s3:GetBucket*\",\"s3:GetEncryptionConfiguration\",\"s3:List*\",\"s3:DeleteObject*\",\"s3:PutObject*\",\"s3:Abort*\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:s3:::cdk-accel-assets-856463869815-us-east-2\",\"arn:aws:s3:::cdk-accel-assets-856463869815-us-east-2/*\"]},{\"Action\":[\"kms:Decrypt\",\"kms:DescribeKey\",\"kms:Encrypt\",\"kms:ReEncrypt*\",\"kms:GenerateDataKey*\"],\"Effect\":\"Allow\",\"Resource\":\"*\"}]}"
  }

  max_session_duration = "3600"
  name                 = "cdk-accel-file-publishing-role-230760004579-us-east-2"
  path                 = "/"

  tags = {
    Accel-P     = "AWSAccelerator"
    Accelerator = "AWSAccelerator"
  }

  tags_all = {
    Accel-P     = "AWSAccelerator"
    Accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--cdk-accel-image-publishing-role-230760004579-ap-northeast-1" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "AWS": "arn:aws:iam::856463869815:root"
      }
    },
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "AWS": "arn:aws:iam::230760004579:role/AWSControlTowerExecution"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "cdk-accel-image-publishing-role-default-policy-230760004579-ap-northeast-1"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"ecr:PutImage\",\"ecr:InitiateLayerUpload\",\"ecr:UploadLayerPart\",\"ecr:CompleteLayerUpload\",\"ecr:BatchCheckLayerAvailability\",\"ecr:DescribeRepositories\",\"ecr:DescribeImages\",\"ecr:BatchGetImage\",\"ecr:GetDownloadUrlForLayer\"],\"Effect\":\"Allow\",\"Resource\":\"arn:aws:ecr:ap-northeast-1:230760004579:repository/cdk-accel-container-assets-230760004579-ap-northeast-1\"},{\"Action\":\"ecr:GetAuthorizationToken\",\"Effect\":\"Allow\",\"Resource\":\"*\"}]}"
  }

  max_session_duration = "3600"
  name                 = "cdk-accel-image-publishing-role-230760004579-ap-northeast-1"
  path                 = "/"

  tags = {
    Accelerator = "AWSAccelerator"
  }

  tags_all = {
    Accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--cdk-accel-image-publishing-role-230760004579-ap-south-1" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "AWS": "arn:aws:iam::856463869815:root"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "cdk-accel-image-publishing-role-default-policy-230760004579-ap-south-1"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"ecr:PutImage\",\"ecr:InitiateLayerUpload\",\"ecr:UploadLayerPart\",\"ecr:CompleteLayerUpload\",\"ecr:BatchCheckLayerAvailability\",\"ecr:DescribeRepositories\",\"ecr:DescribeImages\",\"ecr:BatchGetImage\",\"ecr:GetDownloadUrlForLayer\"],\"Effect\":\"Allow\",\"Resource\":\"arn:aws:ecr:ap-south-1:230760004579:repository/cdk-accel-container-assets-230760004579-ap-south-1\"},{\"Action\":\"ecr:GetAuthorizationToken\",\"Effect\":\"Allow\",\"Resource\":\"*\"}]}"
  }

  max_session_duration = "3600"
  name                 = "cdk-accel-image-publishing-role-230760004579-ap-south-1"
  path                 = "/"

  tags = {
    Accel-P     = "AWSAccelerator"
    Accelerator = "AWSAccelerator"
  }

  tags_all = {
    Accel-P     = "AWSAccelerator"
    Accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--cdk-accel-image-publishing-role-230760004579-ap-southeast-1" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "AWS": "arn:aws:iam::856463869815:root"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "cdk-accel-image-publishing-role-default-policy-230760004579-ap-southeast-1"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"ecr:PutImage\",\"ecr:InitiateLayerUpload\",\"ecr:UploadLayerPart\",\"ecr:CompleteLayerUpload\",\"ecr:BatchCheckLayerAvailability\",\"ecr:DescribeRepositories\",\"ecr:DescribeImages\",\"ecr:BatchGetImage\",\"ecr:GetDownloadUrlForLayer\"],\"Effect\":\"Allow\",\"Resource\":\"arn:aws:ecr:ap-southeast-1:230760004579:repository/cdk-accel-container-assets-230760004579-ap-southeast-1\"},{\"Action\":\"ecr:GetAuthorizationToken\",\"Effect\":\"Allow\",\"Resource\":\"*\"}]}"
  }

  max_session_duration = "3600"
  name                 = "cdk-accel-image-publishing-role-230760004579-ap-southeast-1"
  path                 = "/"

  tags = {
    Accel-P     = "AWSAccelerator"
    Accelerator = "AWSAccelerator"
  }

  tags_all = {
    Accel-P     = "AWSAccelerator"
    Accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--cdk-accel-image-publishing-role-230760004579-ap-southeast-2" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "AWS": "arn:aws:iam::856463869815:root"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "cdk-accel-image-publishing-role-default-policy-230760004579-ap-southeast-2"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"ecr:PutImage\",\"ecr:InitiateLayerUpload\",\"ecr:UploadLayerPart\",\"ecr:CompleteLayerUpload\",\"ecr:BatchCheckLayerAvailability\",\"ecr:DescribeRepositories\",\"ecr:DescribeImages\",\"ecr:BatchGetImage\",\"ecr:GetDownloadUrlForLayer\"],\"Effect\":\"Allow\",\"Resource\":\"arn:aws:ecr:ap-southeast-2:230760004579:repository/cdk-accel-container-assets-230760004579-ap-southeast-2\"},{\"Action\":\"ecr:GetAuthorizationToken\",\"Effect\":\"Allow\",\"Resource\":\"*\"}]}"
  }

  max_session_duration = "3600"
  name                 = "cdk-accel-image-publishing-role-230760004579-ap-southeast-2"
  path                 = "/"

  tags = {
    Accel-P     = "AWSAccelerator"
    Accelerator = "AWSAccelerator"
  }

  tags_all = {
    Accel-P     = "AWSAccelerator"
    Accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--cdk-accel-image-publishing-role-230760004579-ap-southeast-3" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "AWS": "arn:aws:iam::856463869815:root"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "cdk-accel-image-publishing-role-default-policy-230760004579-ap-southeast-3"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"ecr:PutImage\",\"ecr:InitiateLayerUpload\",\"ecr:UploadLayerPart\",\"ecr:CompleteLayerUpload\",\"ecr:BatchCheckLayerAvailability\",\"ecr:DescribeRepositories\",\"ecr:DescribeImages\",\"ecr:BatchGetImage\",\"ecr:GetDownloadUrlForLayer\"],\"Effect\":\"Allow\",\"Resource\":\"arn:aws:ecr:ap-southeast-3:230760004579:repository/cdk-accel-container-assets-230760004579-ap-southeast-3\"},{\"Action\":\"ecr:GetAuthorizationToken\",\"Effect\":\"Allow\",\"Resource\":\"*\"}]}"
  }

  max_session_duration = "3600"
  name                 = "cdk-accel-image-publishing-role-230760004579-ap-southeast-3"
  path                 = "/"

  tags = {
    Accel-P     = "AWSAccelerator"
    Accelerator = "AWSAccelerator"
  }

  tags_all = {
    Accel-P     = "AWSAccelerator"
    Accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--cdk-accel-image-publishing-role-230760004579-eu-central-1" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "AWS": "arn:aws:iam::856463869815:root"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "cdk-accel-image-publishing-role-default-policy-230760004579-eu-central-1"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"ecr:PutImage\",\"ecr:InitiateLayerUpload\",\"ecr:UploadLayerPart\",\"ecr:CompleteLayerUpload\",\"ecr:BatchCheckLayerAvailability\",\"ecr:DescribeRepositories\",\"ecr:DescribeImages\",\"ecr:BatchGetImage\",\"ecr:GetDownloadUrlForLayer\"],\"Effect\":\"Allow\",\"Resource\":\"arn:aws:ecr:eu-central-1:230760004579:repository/cdk-accel-container-assets-230760004579-eu-central-1\"},{\"Action\":\"ecr:GetAuthorizationToken\",\"Effect\":\"Allow\",\"Resource\":\"*\"}]}"
  }

  max_session_duration = "3600"
  name                 = "cdk-accel-image-publishing-role-230760004579-eu-central-1"
  path                 = "/"

  tags = {
    accel-p     = "AWSAccelerator"
    accelerator = "AWSAccelerator"
  }

  tags_all = {
    accel-p     = "AWSAccelerator"
    accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--cdk-accel-image-publishing-role-230760004579-us-east-2" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "AWS": "arn:aws:iam::856463869815:root"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "cdk-accel-image-publishing-role-default-policy-230760004579-us-east-2"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"ecr:PutImage\",\"ecr:InitiateLayerUpload\",\"ecr:UploadLayerPart\",\"ecr:CompleteLayerUpload\",\"ecr:BatchCheckLayerAvailability\",\"ecr:DescribeRepositories\",\"ecr:DescribeImages\",\"ecr:BatchGetImage\",\"ecr:GetDownloadUrlForLayer\"],\"Effect\":\"Allow\",\"Resource\":\"arn:aws:ecr:us-east-2:230760004579:repository/cdk-accel-container-assets-230760004579-us-east-2\"},{\"Action\":\"ecr:GetAuthorizationToken\",\"Effect\":\"Allow\",\"Resource\":\"*\"}]}"
  }

  max_session_duration = "3600"
  name                 = "cdk-accel-image-publishing-role-230760004579-us-east-2"
  path                 = "/"

  tags = {
    Accel-P     = "AWSAccelerator"
    Accelerator = "AWSAccelerator"
  }

  tags_all = {
    Accel-P     = "AWSAccelerator"
    Accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--cdk-accel-lookup-role-230760004579-ap-northeast-1" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "AWS": "arn:aws:iam::856463869815:root"
      }
    },
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "AWS": "arn:aws:iam::230760004579:role/AWSControlTowerExecution"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "LookupRolePolicy"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":\"kms:Decrypt\",\"Effect\":\"Deny\",\"Resource\":\"*\",\"Sid\":\"DontReadSecrets\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/ReadOnlyAccess"]
  max_session_duration = "3600"
  name                 = "cdk-accel-lookup-role-230760004579-ap-northeast-1"
  path                 = "/"

  tags = {
    Accelerator = "AWSAccelerator"
  }

  tags_all = {
    Accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--cdk-accel-lookup-role-230760004579-ap-south-1" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "AWS": "arn:aws:iam::856463869815:root"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "LookupRolePolicy"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":\"kms:Decrypt\",\"Effect\":\"Deny\",\"Resource\":\"*\",\"Sid\":\"DontReadSecrets\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/ReadOnlyAccess"]
  max_session_duration = "3600"
  name                 = "cdk-accel-lookup-role-230760004579-ap-south-1"
  path                 = "/"

  tags = {
    Accel-P     = "AWSAccelerator"
    Accelerator = "AWSAccelerator"
  }

  tags_all = {
    Accel-P     = "AWSAccelerator"
    Accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--cdk-accel-lookup-role-230760004579-ap-southeast-1" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "AWS": "arn:aws:iam::856463869815:root"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "LookupRolePolicy"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":\"kms:Decrypt\",\"Effect\":\"Deny\",\"Resource\":\"*\",\"Sid\":\"DontReadSecrets\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/ReadOnlyAccess"]
  max_session_duration = "3600"
  name                 = "cdk-accel-lookup-role-230760004579-ap-southeast-1"
  path                 = "/"

  tags = {
    Accel-P     = "AWSAccelerator"
    Accelerator = "AWSAccelerator"
  }

  tags_all = {
    Accel-P     = "AWSAccelerator"
    Accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--cdk-accel-lookup-role-230760004579-ap-southeast-2" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "AWS": "arn:aws:iam::856463869815:root"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "LookupRolePolicy"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":\"kms:Decrypt\",\"Effect\":\"Deny\",\"Resource\":\"*\",\"Sid\":\"DontReadSecrets\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/ReadOnlyAccess"]
  max_session_duration = "3600"
  name                 = "cdk-accel-lookup-role-230760004579-ap-southeast-2"
  path                 = "/"

  tags = {
    Accel-P     = "AWSAccelerator"
    Accelerator = "AWSAccelerator"
  }

  tags_all = {
    Accel-P     = "AWSAccelerator"
    Accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--cdk-accel-lookup-role-230760004579-ap-southeast-3" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "AWS": "arn:aws:iam::856463869815:root"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "LookupRolePolicy"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":\"kms:Decrypt\",\"Effect\":\"Deny\",\"Resource\":\"*\",\"Sid\":\"DontReadSecrets\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/ReadOnlyAccess"]
  max_session_duration = "3600"
  name                 = "cdk-accel-lookup-role-230760004579-ap-southeast-3"
  path                 = "/"

  tags = {
    Accel-P     = "AWSAccelerator"
    Accelerator = "AWSAccelerator"
  }

  tags_all = {
    Accel-P     = "AWSAccelerator"
    Accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--cdk-accel-lookup-role-230760004579-eu-central-1" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "AWS": "arn:aws:iam::856463869815:root"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "LookupRolePolicy"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":\"kms:Decrypt\",\"Effect\":\"Deny\",\"Resource\":\"*\",\"Sid\":\"DontReadSecrets\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/ReadOnlyAccess"]
  max_session_duration = "3600"
  name                 = "cdk-accel-lookup-role-230760004579-eu-central-1"
  path                 = "/"

  tags = {
    accel-p     = "AWSAccelerator"
    accelerator = "AWSAccelerator"
  }

  tags_all = {
    accel-p     = "AWSAccelerator"
    accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--cdk-accel-lookup-role-230760004579-us-east-2" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "AWS": "arn:aws:iam::856463869815:root"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "LookupRolePolicy"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":\"kms:Decrypt\",\"Effect\":\"Deny\",\"Resource\":\"*\",\"Sid\":\"DontReadSecrets\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/ReadOnlyAccess"]
  max_session_duration = "3600"
  name                 = "cdk-accel-lookup-role-230760004579-us-east-2"
  path                 = "/"

  tags = {
    Accel-P     = "AWSAccelerator"
    Accelerator = "AWSAccelerator"
  }

  tags_all = {
    Accel-P     = "AWSAccelerator"
    Accelerator = "AWSAccelerator"
  }
}

resource "aws_iam_role" "tfer--cms-code-piepline-service-role" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "codepipeline.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  managed_policy_arns  = ["arn:aws:iam::aws:policy/AWSCodeArtifactAdminAccess", "arn:aws:iam::aws:policy/AWSCodeBuildAdminAccess", "arn:aws:iam::aws:policy/AWSCodeCommitFullAccess", "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryFullAccess", "arn:aws:iam::aws:policy/AmazonECS_FullAccess", "arn:aws:iam::aws:policy/AmazonS3FullAccess", "arn:aws:iam::aws:policy/CloudWatchFullAccess"]
  max_session_duration = "3600"
  name                 = "cms-code-piepline-service-role"
  path                 = "/"
}

resource "aws_iam_role" "tfer--cms-lambda-index-service-role" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      },
      "Sid": ""
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  managed_policy_arns  = ["arn:aws:iam::aws:policy/AmazonAPIGatewayAdministrator", "arn:aws:iam::aws:policy/AmazonSQSFullAccess", "arn:aws:iam::aws:policy/service-role/AWSLambdaBasicExecutionRole"]
  max_session_duration = "3600"
  name                 = "cms-lambda-index-service-role"
  path                 = "/"
}

resource "aws_iam_role" "tfer--codebuild-cloudfront-invalidate-indonesia-service-role" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "codebuild.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  managed_policy_arns  = ["arn:aws:iam::230760004579:policy/service-role/CodeBuildBasePolicy-cloudfront-invalidate-indonesia-ap-southeast-1", "arn:aws:iam::aws:policy/CloudFrontFullAccess"]
  max_session_duration = "3600"
  name                 = "codebuild-cloudfront-invalidate-indonesia-service-role"
  path                 = "/service-role/"
}

resource "aws_iam_role" "tfer--codebuild-sid-cms-backend-ui-uat-v1-service-role" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "codebuild.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  managed_policy_arns  = ["arn:aws:iam::230760004579:policy/service-role/CodeBuildBasePolicy-sid-cms-backend-ui-uat-v1-ap-southeast-3"]
  max_session_duration = "3600"
  name                 = "codebuild-sid-cms-backend-ui-uat-v1-service-role"
  path                 = "/service-role/"
}

resource "aws_iam_role" "tfer--codebuild-sid_backend_product_uat-service-role" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "codebuild.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "authorization"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":\"ecr:GetAuthorizationToken\",\"Effect\":\"Allow\",\"Resource\":\"*\",\"Sid\":\"Statement1\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::230760004579:policy/service-role/CodeBuildBasePolicy-sid_backend_product_uat-ap-southeast-1", "arn:aws:iam::aws:policy/AmazonElasticContainerRegistryPublicFullAccess"]
  max_session_duration = "3600"
  name                 = "codebuild-sid_backend_product_uat-service-role"
  path                 = "/service-role/"
}

resource "aws_iam_role" "tfer--cross-account-code-build-backend-ui" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "codebuild.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  description = "Allows CodeBuild to call AWS services on your behalf."

  inline_policy {
    name   = "code-build"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"sts:*\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:iam::575104245288:role/cross-account-role-common-sph-uat\"],\"Sid\":\"Statement1\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::230760004579:policy/service-role/CodeBuildBasePolicy-cross-account-code-build-backend-ui-ap-southeast-3", "arn:aws:iam::aws:policy/AWSCodeBuildAdminAccess", "arn:aws:iam::aws:policy/AWSCodeCommitFullAccess", "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryFullAccess", "arn:aws:iam::aws:policy/AmazonECS_FullAccess", "arn:aws:iam::aws:policy/AmazonS3FullAccess", "arn:aws:iam::aws:policy/CloudWatchFullAccess"]
  max_session_duration = "3600"
  name                 = "cross-account-code-build-backend-ui"
  path                 = "/"
}

resource "aws_iam_role" "tfer--crossaccount-codebuild-access" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "codebuild.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  description = "Allows CodeBuild to call AWS services on your behalf."

  inline_policy {
    name   = "cross-account-codebuild-indo-uat"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"sts:*\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:iam::575104245288:role/crossaccount-commit-indo-uat\"],\"Sid\":\"Statement1\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::230760004579:policy/service-role/CodeBuildBasePolicy-crossaccount-codebuild-access-ap-southeast-3", "arn:aws:iam::aws:policy/AWSCodeBuildAdminAccess", "arn:aws:iam::aws:policy/AWSCodeCommitFullAccess", "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryFullAccess", "arn:aws:iam::aws:policy/AmazonECS_FullAccess", "arn:aws:iam::aws:policy/AmazonS3FullAccess", "arn:aws:iam::aws:policy/CloudWatchFullAccess"]
  max_session_duration = "3600"
  name                 = "crossaccount-codebuild-access"
  path                 = "/"
}

resource "aws_iam_role" "tfer--ecsInstanceRole" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "ec2.amazonaws.com"
      },
      "Sid": ""
    }
  ],
  "Version": "2008-10-17"
}
POLICY

  managed_policy_arns  = ["arn:aws:iam::aws:policy/service-role/AmazonEC2ContainerServiceforEC2Role"]
  max_session_duration = "3600"
  name                 = "ecsInstanceRole"
  path                 = "/"
}

resource "aws_iam_role" "tfer--leadgeneration-role-v2nrysz5" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "ec2-vpc"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"ec2:CreateNetworkInterface\",\"ec2:DeleteNetworkInterface\",\"ec2:DescribeNetworkInterfaces\"],\"Effect\":\"Allow\",\"Resource\":\"*\",\"Sid\":\"VisualEditor0\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::230760004579:policy/service-role/AWSLambdaBasicExecutionRole-d2dc3d35-dc8e-48fa-9fc0-da4d3d6eb5e1", "arn:aws:iam::aws:policy/AmazonAPIGatewayAdministrator", "arn:aws:iam::aws:policy/SecretsManagerReadWrite"]
  max_session_duration = "3600"
  name                 = "leadgeneration-role-v2nrysz5"
  path                 = "/service-role/"
}

resource "aws_iam_role" "tfer--parallax-lambda-indo-LambdaExecutionRole-Q2EV6ZxRXuuw" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "LambdaLoggingPermissions"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"logs:CreateLogGroup\",\"logs:CreateLogStream\",\"logs:PutLogEvents\"],\"Effect\":\"Allow\",\"Resource\":\"arn:aws:logs:ap-southeast-3:230760004579:log-group:/aws/lambda/cms-parallax-lambda:*\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::aws:policy/AmazonS3FullAccess"]
  max_session_duration = "3600"
  name                 = "parallax-lambda-indo-LambdaExecutionRole-Q2EV6ZxRXuuw"
  path                 = "/"
}

resource "aws_iam_role" "tfer--schduler-start-stop" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "scheduler.amazonaws.com"
      },
      "Sid": "Statement1"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  managed_policy_arns  = ["arn:aws:iam::230760004579:policy/ec2-start-stop"]
  max_session_duration = "3600"
  name                 = "schduler-start-stop"
  path                 = "/"
}

resource "aws_iam_role" "tfer--sd-jakarta-Indonesia-CMS-UAT-vpcflowlogs-role" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "vpc-flow-logs.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "sd-jakarta-Indonesia-CMS-UAT-vpcflowlogs-policy"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"logs:CreateLogStream\",\"logs:PutLogEvents\",\"logs:DescribeLogGroups\",\"logs:DescribeLogStreams\"],\"Effect\":\"Allow\",\"Resource\":\"arn:aws:logs:ap-southeast-3:230760004579:log-group:sd-jakarta-Indonesia-CMS-UAT-vpcflowlogs-loggroup:*\"}]}"
  }

  max_session_duration = "3600"
  name                 = "sd-jakarta-Indonesia-CMS-UAT-vpcflowlogs-role"
  path                 = "/"

  tags = {
    AWS_Solutions = "CustomControlTowerStackSet"
    Country       = "Indonesia"
    Environment   = "UAT"
    Name          = "sd-jakarta-Indonesia-CMS-UAT-vpcflowlogs-role"
    Project       = "CMS"
    Service       = "Common Master"
  }

  tags_all = {
    AWS_Solutions = "CustomControlTowerStackSet"
    Country       = "Indonesia"
    Environment   = "UAT"
    Name          = "sd-jakarta-Indonesia-CMS-UAT-vpcflowlogs-role"
    Project       = "CMS"
    Service       = "Common Master"
  }
}

resource "aws_iam_role" "tfer--sid-cms-application-downtime-role-12f5wcfr" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "lambda.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  managed_policy_arns  = ["arn:aws:iam::230760004579:policy/service-role/AWSLambdaBasicExecutionRole-0e0cdaf9-a277-4c2c-b5f7-03f959c16cd9", "arn:aws:iam::aws:policy/AmazonECS_FullAccess", "arn:aws:iam::aws:policy/AmazonEventBridgeFullAccess"]
  max_session_duration = "3600"
  name                 = "sid-cms-application-downtime-role-12f5wcfr"
  path                 = "/service-role/"
}

resource "aws_iam_role" "tfer--sid-cms-backend-content-uat" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "codebuild.amazonaws.com"
      },
      "Sid": ""
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "cross-account-policy"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"sts:AssumeRole\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:iam::863432164377:role/cross-account-indonesia\"],\"Sid\":\"Statement1\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::230760004579:policy/service-role/CodeBuildBasePolicy-sid-cms-backend-content-uat-ap-southeast-1", "arn:aws:iam::230760004579:policy/service-role/CodeBuildBasePolicy-sid-cms-backend-content-uat-ap-southeast-3", "arn:aws:iam::230760004579:policy/service-role/CodeBuildBasePolicy-sid_backend_content-ap-southeast-1", "arn:aws:iam::aws:policy/AWSCodeArtifactAdminAccess", "arn:aws:iam::aws:policy/AWSCodeCommitFullAccess", "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryFullAccess", "arn:aws:iam::aws:policy/AmazonECS_FullAccess", "arn:aws:iam::aws:policy/AmazonS3FullAccess", "arn:aws:iam::aws:policy/AmazonSQSFullAccess", "arn:aws:iam::aws:policy/CloudWatchFullAccess"]
  max_session_duration = "3600"
  name                 = "sid-cms-backend-content-uat"
  path                 = "/"
}

resource "aws_iam_role" "tfer--sid-cms-backend-product-uat" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "codebuild.amazonaws.com"
      },
      "Sid": ""
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "cross-account-policy"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"sts:AssumeRole\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:iam::863432164377:role/cross-account-indonesia\"],\"Sid\":\"Statement1\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::230760004579:policy/service-role/CodeBuildBasePolicy-sid-cms-backend-product-uat-ap-southeast-3", "arn:aws:iam::aws:policy/AWSCodeArtifactAdminAccess", "arn:aws:iam::aws:policy/AWSCodeCommitFullAccess", "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryFullAccess", "arn:aws:iam::aws:policy/AmazonECS_FullAccess", "arn:aws:iam::aws:policy/AmazonS3FullAccess", "arn:aws:iam::aws:policy/AmazonSQSFullAccess", "arn:aws:iam::aws:policy/CloudWatchFullAccess"]
  max_session_duration = "3600"
  name                 = "sid-cms-backend-product-uat"
  path                 = "/"
}

resource "aws_iam_role" "tfer--sid-cms-backend-ui-uat" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "codebuild.amazonaws.com"
      },
      "Sid": ""
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  managed_policy_arns  = ["arn:aws:iam::230760004579:policy/service-role/CodeBuildBasePolicy-sid_backend_ui_uat-ap-southeast-1", "arn:aws:iam::aws:policy/AWSCodeArtifactAdminAccess", "arn:aws:iam::aws:policy/AWSCodeCommitFullAccess", "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryFullAccess", "arn:aws:iam::aws:policy/AmazonECS_FullAccess", "arn:aws:iam::aws:policy/AmazonS3FullAccess", "arn:aws:iam::aws:policy/AmazonSQSFullAccess", "arn:aws:iam::aws:policy/CloudWatchFullAccess"]
  max_session_duration = "3600"
  name                 = "sid-cms-backend-ui-uat"
  path                 = "/"
}

resource "aws_iam_role" "tfer--sid-cms-frontend-content-uat" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "codebuild.amazonaws.com"
      },
      "Sid": ""
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "cross-account-policy"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"sts:AssumeRole\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:iam::863432164377:role/cross-account-indonesia\"],\"Sid\":\"Statement1\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::230760004579:policy/service-role/CodeBuildBasePolicy-sid-cms-frontend-content-uat-ap-southeast-3", "arn:aws:iam::230760004579:policy/service-role/CodeBuildBasePolicy-sid_frontend_content_uat-ap-southeast-1", "arn:aws:iam::aws:policy/AWSCodeArtifactAdminAccess", "arn:aws:iam::aws:policy/AWSCodeCommitFullAccess", "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryFullAccess", "arn:aws:iam::aws:policy/AmazonECS_FullAccess", "arn:aws:iam::aws:policy/AmazonS3FullAccess", "arn:aws:iam::aws:policy/AmazonSQSFullAccess", "arn:aws:iam::aws:policy/CloudWatchFullAccess"]
  max_session_duration = "3600"
  name                 = "sid-cms-frontend-content-uat"
  path                 = "/"
}

resource "aws_iam_role" "tfer--sid-cms-frontend-product-uat" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "codebuild.amazonaws.com"
      },
      "Sid": ""
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  inline_policy {
    name   = "cross-account-policy"
    policy = "{\"Version\":\"2012-10-17\",\"Statement\":[{\"Action\":[\"sts:AssumeRole\"],\"Effect\":\"Allow\",\"Resource\":[\"arn:aws:iam::863432164377:role/cross-account-indonesia\"],\"Sid\":\"Statement1\"}]}"
  }

  managed_policy_arns  = ["arn:aws:iam::230760004579:policy/service-role/CodeBuildBasePolicy-sid-cms-frontend-product-uat-ap-southeast-3", "arn:aws:iam::230760004579:policy/service-role/CodeBuildBasePolicy-sid_frontend_product_uat-ap-southeast-1", "arn:aws:iam::aws:policy/AWSCodeArtifactAdminAccess", "arn:aws:iam::aws:policy/AWSCodeCommitFullAccess", "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryFullAccess", "arn:aws:iam::aws:policy/AmazonECS_FullAccess", "arn:aws:iam::aws:policy/AmazonS3FullAccess", "arn:aws:iam::aws:policy/AmazonSQSFullAccess", "arn:aws:iam::aws:policy/CloudWatchFullAccess"]
  max_session_duration = "3600"
  name                 = "sid-cms-frontend-product-uat"
  path                 = "/"
}

resource "aws_iam_role" "tfer--sid-cms-frontend-ui-uat" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "codebuild.amazonaws.com"
      },
      "Sid": ""
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  managed_policy_arns  = ["arn:aws:iam::230760004579:policy/service-role/CodeBuildBasePolicy-sid-cms-frontend-ui-uat-ap-southeast-3", "arn:aws:iam::230760004579:policy/service-role/CodeBuildBasePolicy-sid_frontend_ui_uat-ap-southeast-1", "arn:aws:iam::aws:policy/AWSCodeArtifactAdminAccess", "arn:aws:iam::aws:policy/AWSCodeCommitFullAccess", "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryFullAccess", "arn:aws:iam::aws:policy/AmazonECS_FullAccess", "arn:aws:iam::aws:policy/AmazonS3FullAccess", "arn:aws:iam::aws:policy/AmazonSQSFullAccess", "arn:aws:iam::aws:policy/CloudWatchFullAccess"]
  max_session_duration = "3600"
  name                 = "sid-cms-frontend-ui-uat"
  path                 = "/"
}

resource "aws_iam_role" "tfer--sid-cms-uat-ecs-ec2-role" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "ec2.amazonaws.com"
      },
      "Sid": ""
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  managed_policy_arns  = ["arn:aws:iam::aws:policy/AmazonECS_FullAccess", "arn:aws:iam::aws:policy/service-role/AmazonEC2ContainerServiceforEC2Role", "arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy"]
  max_session_duration = "3600"
  name                 = "sid-cms-uat-ecs-ec2-role"
  path                 = "/"
}

resource "aws_iam_role" "tfer--sid-cms-uat-task-execution-role" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "ecs-tasks.amazonaws.com"
      },
      "Sid": ""
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  managed_policy_arns  = ["arn:aws:iam::aws:policy/AWSCodeArtifactAdminAccess", "arn:aws:iam::aws:policy/AWSCodeCommitFullAccess", "arn:aws:iam::aws:policy/AWSLambda_FullAccess", "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryFullAccess", "arn:aws:iam::aws:policy/AmazonS3FullAccess", "arn:aws:iam::aws:policy/AmazonSESFullAccess", "arn:aws:iam::aws:policy/AmazonSQSFullAccess", "arn:aws:iam::aws:policy/CloudFrontFullAccess", "arn:aws:iam::aws:policy/CloudWatchFullAccess", "arn:aws:iam::aws:policy/service-role/AmazonECSTaskExecutionRolePolicy"]
  max_session_duration = "3600"
  name                 = "sid-cms-uat-task-execution-role"
  path                 = "/"
}

resource "aws_iam_role" "tfer--sid-cms-uat-task-role" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "ecs-tasks.amazonaws.com"
      },
      "Sid": ""
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  managed_policy_arns  = ["arn:aws:iam::aws:policy/AWSLambda_FullAccess", "arn:aws:iam::aws:policy/AmazonEC2ContainerRegistryFullAccess", "arn:aws:iam::aws:policy/AmazonECS_FullAccess", "arn:aws:iam::aws:policy/AmazonS3FullAccess", "arn:aws:iam::aws:policy/AmazonSESFullAccess", "arn:aws:iam::aws:policy/AmazonSQSFullAccess", "arn:aws:iam::aws:policy/CloudFrontFullAccess", "arn:aws:iam::aws:policy/CloudWatchFullAccess", "arn:aws:iam::aws:policy/service-role/AWSLambdaSQSQueueExecutionRole"]
  max_session_duration = "3600"
  name                 = "sid-cms-uat-task-role"
  path                 = "/"
}

resource "aws_iam_role" "tfer--ssm-agent" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "ec2.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  description          = "Allows EC2 instances to call AWS services on your behalf."
  managed_policy_arns  = ["arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore", "arn:aws:iam::aws:policy/CloudWatchAgentServerPolicy"]
  max_session_duration = "3600"
  name                 = "ssm-agent"
  path                 = "/"
}

resource "aws_iam_role" "tfer--stacksets-exec-bb855ee94d6f3bb7538e5d80d1687d55" {
  assume_role_policy = <<POLICY
{
  "Id": "stacksets-exec-bb855ee94d6f3bb7538e5d80d1687d55-assume-role-policy",
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "AWS": "arn:aws:iam::856463869815:role/aws-service-role/stacksets.cloudformation.amazonaws.com/AWSServiceRoleForCloudFormationStackSetsOrgAdmin"
      },
      "Sid": "1"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  description          = "Role created by AWSCloudFormation StackSets"
  managed_policy_arns  = ["arn:aws:iam::aws:policy/AdministratorAccess"]
  max_session_duration = "3600"
  name                 = "stacksets-exec-bb855ee94d6f3bb7538e5d80d1687d55"
  name_prefix          = "stacksets-exec-bb855e"
  path                 = "/"
}

resource "aws_iam_role" "tfer--test-1698906400405" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "Service": "events.amazonaws.com"
      }
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  managed_policy_arns  = ["arn:aws:iam::230760004579:policy/service-role/test-1698906400405"]
  max_session_duration = "3600"
  name                 = "test-1698906400405"
  path                 = "/service-role/"
}

resource "aws_iam_role" "tfer--uipl-sd-cms-indonesia-jakarta-uat-account-billing-caa-role" {
  assume_role_policy = <<POLICY
{
  "Statement": [
    {
      "Action": "sts:AssumeRole",
      "Effect": "Allow",
      "Principal": {
        "AWS": "arn:aws:iam::818789944470:root"
      }
    }
  ],
  "Version": "2008-10-17"
}
POLICY

  managed_policy_arns  = ["arn:aws:iam::aws:policy/job-function/Billing"]
  max_session_duration = "3600"
  name                 = "uipl-sd-cms-indonesia-jakarta-uat-account-billing-caa-role"
  path                 = "/"
}
