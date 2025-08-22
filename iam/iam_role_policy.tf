resource "aws_iam_role_policy" "tfer--AWSAccelerator-AssetsAccessRole_AssetAccessRole230760004579DefaultPolicy5BA777C1" {
  name = "AssetAccessRole230760004579DefaultPolicy5BA777C1"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "s3:GetObject*",
        "s3:ListBucket"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:s3:::aws-accelerator-assets-856463869815-ap-south-1",
        "arn:aws:s3:::aws-accelerator-assets-856463869815-ap-south-1/*"
      ]
    },
    {
      "Action": "acm:ImportCertificate",
      "Effect": "Allow",
      "Resource": "arn:aws:acm:*:230760004579:certificate/*"
    },
    {
      "Action": [
        "acm:RequestCertificate",
        "acm:DeleteCertificate"
      ],
      "Effect": "Allow",
      "Resource": "*"
    },
    {
      "Action": [
        "ssm:PutParameter",
        "ssm:DeleteParameter",
        "ssm:GetParameter"
      ],
      "Effect": "Allow",
      "Resource": "arn:aws:ssm:*:230760004579:parameter/*"
    },
    {
      "Action": "kms:Decrypt",
      "Effect": "Allow",
      "Resource": "arn:aws:kms:ap-south-1:856463869815:key/5dc9b34d-41f0-4182-bd04-81cbcdcd01d0"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-AssetsAccessRole"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-CrossAccount-ServiceCatalog-Role_default" {
  name = "default"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "iam:GetGroup",
        "iam:GetRole",
        "iam:GetUser",
        "iam:ListRoles",
        "servicecatalog:AcceptPortfolioShare",
        "servicecatalog:AssociatePrincipalWithPortfolio",
        "servicecatalog:DisassociatePrincipalFromPortfolio",
        "servicecatalog:ListAcceptedPortfolioShares",
        "servicecatalog:ListPrincipalsForPortfolio"
      ],
      "Condition": {
        "ArnLike": {
          "aws:PrincipalARN": [
            "arn:aws:iam::*:role/AWSAccelerator-*"
          ]
        }
      },
      "Effect": "Allow",
      "Resource": "*"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-CrossAccount-ServiceCatalog-Role"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-CrossAccountSsmParameterShare_default" {
  name = "default"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "ssm:PutParameter",
        "ssm:DeleteParameter",
        "ssm:GetParameter"
      ],
      "Effect": "Allow",
      "Resource": "arn:aws:ssm:*:*:parameter/accelerator*"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-CrossAccountSsmParameterShare"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-LoggingSta-CustomSsmGetParameterVal-13K236LXVEP8B_Inline" {
  name = "Inline"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "ssm:GetParameters",
        "ssm:GetParameter",
        "ssm:DescribeParameters"
      ],
      "Effect": "Allow",
      "Resource": [
        "*"
      ],
      "Sid": "SsmGetParameterActions"
    },
    {
      "Action": [
        "sts:AssumeRole"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:iam::*:role/AWSAccelerator*"
      ],
      "Sid": "StsAssumeRoleActions"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-LoggingSta-CustomSsmGetParameterVal-13K236LXVEP8B"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-LoggingSta-CustomSsmGetParameterVal-182LPN8XC4668_Inline" {
  name = "Inline"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "ssm:GetParameters",
        "ssm:GetParameter",
        "ssm:DescribeParameters"
      ],
      "Effect": "Allow",
      "Resource": [
        "*"
      ],
      "Sid": "SsmGetParameterActions"
    },
    {
      "Action": [
        "sts:AssumeRole"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:iam::*:role/AWSAccelerator*"
      ],
      "Sid": "StsAssumeRoleActions"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-LoggingSta-CustomSsmGetParameterVal-182LPN8XC4668"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-LoggingSta-CustomSsmGetParameterVal-18M8UZHA97SG8_Inline" {
  name = "Inline"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "ssm:GetParameters",
        "ssm:GetParameter",
        "ssm:DescribeParameters"
      ],
      "Effect": "Allow",
      "Resource": [
        "*"
      ],
      "Sid": "SsmGetParameterActions"
    },
    {
      "Action": [
        "sts:AssumeRole"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:iam::*:role/AWSAccelerator*"
      ],
      "Sid": "StsAssumeRoleActions"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-LoggingSta-CustomSsmGetParameterVal-18M8UZHA97SG8"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-LoggingSta-CustomSsmGetParameterVal-C7Z37U0LQXXH_Inline" {
  name = "Inline"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "ssm:GetParameters",
        "ssm:GetParameter",
        "ssm:DescribeParameters"
      ],
      "Effect": "Allow",
      "Resource": [
        "*"
      ],
      "Sid": "SsmGetParameterActions"
    },
    {
      "Action": [
        "sts:AssumeRole"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:iam::*:role/AWSAccelerator*"
      ],
      "Sid": "StsAssumeRoleActions"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-LoggingSta-CustomSsmGetParameterVal-C7Z37U0LQXXH"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-LoggingSta-CustomSsmGetParameterVal-NZ9YI4MR9R7X_Inline" {
  name = "Inline"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "ssm:GetParameters",
        "ssm:GetParameter",
        "ssm:DescribeParameters"
      ],
      "Effect": "Allow",
      "Resource": [
        "*"
      ],
      "Sid": "SsmGetParameterActions"
    },
    {
      "Action": [
        "sts:AssumeRole"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:iam::*:role/AWSAccelerator*"
      ],
      "Sid": "StsAssumeRoleActions"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-LoggingSta-CustomSsmGetParameterVal-NZ9YI4MR9R7X"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-LoggingSta-CustomSsmGetParameterValu-8cOWh8m6ebGF_Inline" {
  name = "Inline"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "ssm:GetParameters",
        "ssm:GetParameter",
        "ssm:DescribeParameters"
      ],
      "Effect": "Allow",
      "Resource": [
        "*"
      ],
      "Sid": "SsmGetParameterActions"
    },
    {
      "Action": [
        "sts:AssumeRole"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:iam::*:role/AWSAccelerator*"
      ],
      "Sid": "StsAssumeRoleActions"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-LoggingSta-CustomSsmGetParameterValu-8cOWh8m6ebGF"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-LoggingSta-CustomSsmGetParameterValu-hFqh9tZgzWBh_Inline" {
  name = "Inline"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "ssm:GetParameters",
        "ssm:GetParameter",
        "ssm:DescribeParameters"
      ],
      "Effect": "Allow",
      "Resource": [
        "*"
      ],
      "Sid": "SsmGetParameterActions"
    },
    {
      "Action": [
        "sts:AssumeRole"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:iam::*:role/AWSAccelerator*"
      ],
      "Sid": "StsAssumeRoleActions"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-LoggingSta-CustomSsmGetParameterValu-hFqh9tZgzWBh"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-LoggingSta-CustomUpdateSubscription-15WVA52BHUP3I_Inline" {
  name = "Inline"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "logs:PutRetentionPolicy",
        "logs:AssociateKmsKey",
        "logs:DescribeLogGroups",
        "logs:DescribeSubscriptionFilters"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:logs:us-east-2:230760004579:log-group:*"
      ]
    },
    {
      "Action": [
        "logs:PutSubscriptionFilter",
        "logs:DeleteSubscriptionFilter"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:logs:us-east-2:230760004579:log-group:*",
        "arn:aws:logs:us-east-2:138058721991:destination:*"
      ]
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-LoggingSta-CustomUpdateSubscription-15WVA52BHUP3I"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-LoggingSta-CustomUpdateSubscription-1FU8UND66YUR2_Inline" {
  name = "Inline"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "logs:PutRetentionPolicy",
        "logs:AssociateKmsKey",
        "logs:DescribeLogGroups",
        "logs:DescribeSubscriptionFilters"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:logs:ap-southeast-3:230760004579:log-group:*"
      ]
    },
    {
      "Action": [
        "logs:PutSubscriptionFilter",
        "logs:DeleteSubscriptionFilter"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:logs:ap-southeast-3:230760004579:log-group:*",
        "arn:aws:logs:ap-southeast-3:138058721991:destination:*"
      ]
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-LoggingSta-CustomUpdateSubscription-1FU8UND66YUR2"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-LoggingSta-CustomUpdateSubscription-2CX1FLPNHZ5E_Inline" {
  name = "Inline"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "logs:PutRetentionPolicy",
        "logs:AssociateKmsKey",
        "logs:DescribeLogGroups",
        "logs:DescribeSubscriptionFilters"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:logs:ap-southeast-2:230760004579:log-group:*"
      ]
    },
    {
      "Action": [
        "logs:PutSubscriptionFilter",
        "logs:DeleteSubscriptionFilter"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:logs:ap-southeast-2:230760004579:log-group:*",
        "arn:aws:logs:ap-southeast-2:138058721991:destination:*"
      ]
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-LoggingSta-CustomUpdateSubscription-2CX1FLPNHZ5E"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-LoggingSta-CustomUpdateSubscription-KE9CMJXRQCX5_Inline" {
  name = "Inline"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "logs:PutRetentionPolicy",
        "logs:AssociateKmsKey",
        "logs:DescribeLogGroups",
        "logs:DescribeSubscriptionFilters"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:logs:ap-south-1:230760004579:log-group:*"
      ]
    },
    {
      "Action": [
        "logs:PutSubscriptionFilter",
        "logs:DeleteSubscriptionFilter"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:logs:ap-south-1:230760004579:log-group:*",
        "arn:aws:logs:ap-south-1:138058721991:destination:*"
      ]
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-LoggingSta-CustomUpdateSubscription-KE9CMJXRQCX5"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-LoggingSta-CustomUpdateSubscription-Q3KLRC4B2UCJ_Inline" {
  name = "Inline"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "logs:PutRetentionPolicy",
        "logs:AssociateKmsKey",
        "logs:DescribeLogGroups",
        "logs:DescribeSubscriptionFilters"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:logs:ap-southeast-1:230760004579:log-group:*"
      ]
    },
    {
      "Action": [
        "logs:PutSubscriptionFilter",
        "logs:DeleteSubscriptionFilter"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:logs:ap-southeast-1:230760004579:log-group:*",
        "arn:aws:logs:ap-southeast-1:138058721991:destination:*"
      ]
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-LoggingSta-CustomUpdateSubscription-Q3KLRC4B2UCJ"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-LoggingSta-CustomUpdateSubscriptionF-TJMRbWDdbG0D_Inline" {
  name = "Inline"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "logs:PutRetentionPolicy",
        "logs:AssociateKmsKey",
        "logs:DescribeLogGroups",
        "logs:DescribeSubscriptionFilters"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:logs:eu-central-1:230760004579:log-group:*"
      ]
    },
    {
      "Action": [
        "logs:PutSubscriptionFilter",
        "logs:DeleteSubscriptionFilter"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:logs:eu-central-1:230760004579:log-group:*",
        "arn:aws:logs:eu-central-1:138058721991:destination:*"
      ]
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-LoggingSta-CustomUpdateSubscriptionF-TJMRbWDdbG0D"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-LoggingSta-CustomUpdateSubscriptionF-aoHzpcsyVmxA_Inline" {
  name = "Inline"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "logs:PutRetentionPolicy",
        "logs:AssociateKmsKey",
        "logs:DescribeLogGroups",
        "logs:DescribeSubscriptionFilters"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:logs:ap-northeast-1:230760004579:log-group:*"
      ]
    },
    {
      "Action": [
        "logs:PutSubscriptionFilter",
        "logs:DeleteSubscriptionFilter"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:logs:ap-northeast-1:230760004579:log-group:*",
        "arn:aws:logs:ap-northeast-1:138058721991:destination:*"
      ]
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-LoggingSta-CustomUpdateSubscriptionF-aoHzpcsyVmxA"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-LoggingSta-NewCloudWatchLogsCreateE-12K3MI9D9QNZV_NewCloudWatchLogsCreateEventSetLogRetentionSubscriptionFunctionServiceRoleDefaultPolicy5DE2EB5C" {
  name = "NewCloudWatchLogsCreateEventSetLogRetentionSubscriptionFunctionServiceRoleDefaultPolicy5DE2EB5C"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "logs:PutRetentionPolicy",
        "logs:AssociateKmsKey",
        "logs:DescribeLogGroups",
        "logs:DescribeSubscriptionFilters"
      ],
      "Effect": "Allow",
      "Resource": "arn:aws:logs:ap-southeast-1:230760004579:log-group:*"
    },
    {
      "Action": [
        "logs:PutSubscriptionFilter",
        "logs:DeleteSubscriptionFilter"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:logs:ap-southeast-1:230760004579:log-group:*",
        "arn:aws:logs:ap-southeast-1:138058721991:destination:*"
      ]
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-LoggingSta-NewCloudWatchLogsCreateE-12K3MI9D9QNZV"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-LoggingSta-NewCloudWatchLogsCreateE-1IVFA52AOWJHP_NewCloudWatchLogsCreateEventSetLogRetentionSubscriptionFunctionServiceRoleDefaultPolicy5DE2EB5C" {
  name = "NewCloudWatchLogsCreateEventSetLogRetentionSubscriptionFunctionServiceRoleDefaultPolicy5DE2EB5C"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "logs:PutRetentionPolicy",
        "logs:AssociateKmsKey",
        "logs:DescribeLogGroups",
        "logs:DescribeSubscriptionFilters"
      ],
      "Effect": "Allow",
      "Resource": "arn:aws:logs:ap-southeast-2:230760004579:log-group:*"
    },
    {
      "Action": [
        "logs:PutSubscriptionFilter",
        "logs:DeleteSubscriptionFilter"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:logs:ap-southeast-2:230760004579:log-group:*",
        "arn:aws:logs:ap-southeast-2:138058721991:destination:*"
      ]
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-LoggingSta-NewCloudWatchLogsCreateE-1IVFA52AOWJHP"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-LoggingSta-NewCloudWatchLogsCreateE-1S64LYJLCT9TZ_NewCloudWatchLogsCreateEventSetLogRetentionSubscriptionFunctionServiceRoleDefaultPolicy5DE2EB5C" {
  name = "NewCloudWatchLogsCreateEventSetLogRetentionSubscriptionFunctionServiceRoleDefaultPolicy5DE2EB5C"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "logs:PutRetentionPolicy",
        "logs:AssociateKmsKey",
        "logs:DescribeLogGroups",
        "logs:DescribeSubscriptionFilters"
      ],
      "Effect": "Allow",
      "Resource": "arn:aws:logs:ap-south-1:230760004579:log-group:*"
    },
    {
      "Action": [
        "logs:PutSubscriptionFilter",
        "logs:DeleteSubscriptionFilter"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:logs:ap-south-1:230760004579:log-group:*",
        "arn:aws:logs:ap-south-1:138058721991:destination:*"
      ]
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-LoggingSta-NewCloudWatchLogsCreateE-1S64LYJLCT9TZ"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-LoggingSta-NewCloudWatchLogsCreateE-CJQUX9NWIYOW_NewCloudWatchLogsCreateEventSetLogRetentionSubscriptionFunctionServiceRoleDefaultPolicy5DE2EB5C" {
  name = "NewCloudWatchLogsCreateEventSetLogRetentionSubscriptionFunctionServiceRoleDefaultPolicy5DE2EB5C"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "logs:PutRetentionPolicy",
        "logs:AssociateKmsKey",
        "logs:DescribeLogGroups",
        "logs:DescribeSubscriptionFilters"
      ],
      "Effect": "Allow",
      "Resource": "arn:aws:logs:ap-southeast-3:230760004579:log-group:*"
    },
    {
      "Action": [
        "logs:PutSubscriptionFilter",
        "logs:DeleteSubscriptionFilter"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:logs:ap-southeast-3:230760004579:log-group:*",
        "arn:aws:logs:ap-southeast-3:138058721991:destination:*"
      ]
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-LoggingSta-NewCloudWatchLogsCreateE-CJQUX9NWIYOW"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-LoggingSta-NewCloudWatchLogsCreateE-HFJKCYH8WYMQ_NewCloudWatchLogsCreateEventSetLogRetentionSubscriptionFunctionServiceRoleDefaultPolicy5DE2EB5C" {
  name = "NewCloudWatchLogsCreateEventSetLogRetentionSubscriptionFunctionServiceRoleDefaultPolicy5DE2EB5C"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "logs:PutRetentionPolicy",
        "logs:AssociateKmsKey",
        "logs:DescribeLogGroups",
        "logs:DescribeSubscriptionFilters"
      ],
      "Effect": "Allow",
      "Resource": "arn:aws:logs:us-east-2:230760004579:log-group:*"
    },
    {
      "Action": [
        "logs:PutSubscriptionFilter",
        "logs:DeleteSubscriptionFilter"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:logs:us-east-2:230760004579:log-group:*",
        "arn:aws:logs:us-east-2:138058721991:destination:*"
      ]
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-LoggingSta-NewCloudWatchLogsCreateE-HFJKCYH8WYMQ"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-LoggingSta-NewCloudWatchLogsCreateEv-GHenQ1E67Dpk_NewCloudWatchLogsCreateEventSetLogRetentionSubscriptionFunctionServiceRoleDefaultPolicy5DE2EB5C" {
  name = "NewCloudWatchLogsCreateEventSetLogRetentionSubscriptionFunctionServiceRoleDefaultPolicy5DE2EB5C"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "logs:PutRetentionPolicy",
        "logs:AssociateKmsKey",
        "logs:DescribeLogGroups",
        "logs:DescribeSubscriptionFilters"
      ],
      "Effect": "Allow",
      "Resource": "arn:aws:logs:ap-northeast-1:230760004579:log-group:*"
    },
    {
      "Action": [
        "logs:PutSubscriptionFilter",
        "logs:DeleteSubscriptionFilter"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:logs:ap-northeast-1:230760004579:log-group:*",
        "arn:aws:logs:ap-northeast-1:138058721991:destination:*"
      ]
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-LoggingSta-NewCloudWatchLogsCreateEv-GHenQ1E67Dpk"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-LoggingSta-NewCloudWatchLogsCreateEv-XjExlwlNlpxv_NewCloudWatchLogsCreateEventSetLogRetentionSubscriptionFunctionServiceRoleDefaultPolicy5DE2EB5C" {
  name = "NewCloudWatchLogsCreateEventSetLogRetentionSubscriptionFunctionServiceRoleDefaultPolicy5DE2EB5C"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "logs:PutRetentionPolicy",
        "logs:AssociateKmsKey",
        "logs:DescribeLogGroups",
        "logs:DescribeSubscriptionFilters"
      ],
      "Effect": "Allow",
      "Resource": "arn:aws:logs:eu-central-1:230760004579:log-group:*"
    },
    {
      "Action": [
        "logs:PutSubscriptionFilter",
        "logs:DeleteSubscriptionFilter"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:logs:eu-central-1:230760004579:log-group:*",
        "arn:aws:logs:eu-central-1:138058721991:destination:*"
      ]
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-LoggingSta-NewCloudWatchLogsCreateEv-XjExlwlNlpxv"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-LoggingSta-SubscriptionFilterRoleB0-1IO6B705FY5DN_accessLogEvents" {
  name = "accessLogEvents"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": "logs:PutLogEvents",
      "Effect": "Allow",
      "Resource": "*"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-LoggingSta-SubscriptionFilterRoleB0-1IO6B705FY5DN"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-LoggingSta-SubscriptionFilterRoleB0-1S0KEFK1AVRJO_accessLogEvents" {
  name = "accessLogEvents"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": "logs:PutLogEvents",
      "Effect": "Allow",
      "Resource": "*"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-LoggingSta-SubscriptionFilterRoleB0-1S0KEFK1AVRJO"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-LoggingSta-SubscriptionFilterRoleB0-76EI4VIAYOG7_accessLogEvents" {
  name = "accessLogEvents"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": "logs:PutLogEvents",
      "Effect": "Allow",
      "Resource": "*"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-LoggingSta-SubscriptionFilterRoleB0-76EI4VIAYOG7"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-LoggingSta-SubscriptionFilterRoleB0-JOZ75E36JZQV_accessLogEvents" {
  name = "accessLogEvents"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": "logs:PutLogEvents",
      "Effect": "Allow",
      "Resource": "*"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-LoggingSta-SubscriptionFilterRoleB0-JOZ75E36JZQV"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-LoggingSta-SubscriptionFilterRoleB0-ZTZNRD6HA426_accessLogEvents" {
  name = "accessLogEvents"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": "logs:PutLogEvents",
      "Effect": "Allow",
      "Resource": "*"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-LoggingSta-SubscriptionFilterRoleB0-ZTZNRD6HA426"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-LoggingSta-SubscriptionFilterRoleB0B-N1npr6tfba9S_accessLogEvents" {
  name = "accessLogEvents"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": "logs:PutLogEvents",
      "Effect": "Allow",
      "Resource": "*"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-LoggingSta-SubscriptionFilterRoleB0B-N1npr6tfba9S"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-LoggingSta-SubscriptionFilterRoleB0B-tx7aGAoZL8TV_accessLogEvents" {
  name = "accessLogEvents"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": "logs:PutLogEvents",
      "Effect": "Allow",
      "Resource": "*"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-LoggingSta-SubscriptionFilterRoleB0B-tx7aGAoZL8TV"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-NetworkVpc-CustomDeleteDefaultVpcCu-11LPMFP8XEM9D_Inline" {
  name = "Inline"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "ec2:DeleteInternetGateway",
        "ec2:DetachInternetGateway",
        "ec2:DeleteNetworkAcl",
        "ec2:DeleteRoute",
        "ec2:DeleteSecurityGroup",
        "ec2:DeleteSubnet",
        "ec2:DeleteVpc",
        "ec2:DescribeInternetGateways",
        "ec2:DescribeNetworkAcls",
        "ec2:DescribeRouteTables",
        "ec2:DescribeSecurityGroups",
        "ec2:DescribeSubnets",
        "ec2:DescribeVpcs"
      ],
      "Effect": "Allow",
      "Resource": "*"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-NetworkVpc-CustomDeleteDefaultVpcCu-11LPMFP8XEM9D"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-NetworkVpc-CustomDeleteDefaultVpcCu-172QH6Z2SL0GH_Inline" {
  name = "Inline"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "ec2:DeleteInternetGateway",
        "ec2:DetachInternetGateway",
        "ec2:DeleteNetworkAcl",
        "ec2:DeleteRoute",
        "ec2:DeleteSecurityGroup",
        "ec2:DeleteSubnet",
        "ec2:DeleteVpc",
        "ec2:DescribeInternetGateways",
        "ec2:DescribeNetworkAcls",
        "ec2:DescribeRouteTables",
        "ec2:DescribeSecurityGroups",
        "ec2:DescribeSubnets",
        "ec2:DescribeVpcs"
      ],
      "Effect": "Allow",
      "Resource": "*"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-NetworkVpc-CustomDeleteDefaultVpcCu-172QH6Z2SL0GH"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-NetworkVpc-CustomDeleteDefaultVpcCu-1RODW66SNS4SM_Inline" {
  name = "Inline"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "ec2:DeleteInternetGateway",
        "ec2:DetachInternetGateway",
        "ec2:DeleteNetworkAcl",
        "ec2:DeleteRoute",
        "ec2:DeleteSecurityGroup",
        "ec2:DeleteSubnet",
        "ec2:DeleteVpc",
        "ec2:DescribeInternetGateways",
        "ec2:DescribeNetworkAcls",
        "ec2:DescribeRouteTables",
        "ec2:DescribeSecurityGroups",
        "ec2:DescribeSubnets",
        "ec2:DescribeVpcs"
      ],
      "Effect": "Allow",
      "Resource": "*"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-NetworkVpc-CustomDeleteDefaultVpcCu-1RODW66SNS4SM"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-NetworkVpc-CustomDeleteDefaultVpcCu-2MW7014CI7D0_Inline" {
  name = "Inline"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "ec2:DeleteInternetGateway",
        "ec2:DetachInternetGateway",
        "ec2:DeleteNetworkAcl",
        "ec2:DeleteRoute",
        "ec2:DeleteSecurityGroup",
        "ec2:DeleteSubnet",
        "ec2:DeleteVpc",
        "ec2:DescribeInternetGateways",
        "ec2:DescribeNetworkAcls",
        "ec2:DescribeRouteTables",
        "ec2:DescribeSecurityGroups",
        "ec2:DescribeSubnets",
        "ec2:DescribeVpcs"
      ],
      "Effect": "Allow",
      "Resource": "*"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-NetworkVpc-CustomDeleteDefaultVpcCu-2MW7014CI7D0"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-NetworkVpc-CustomDeleteDefaultVpcCu-BFBWT9ZTX1Q3_Inline" {
  name = "Inline"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "ec2:DeleteInternetGateway",
        "ec2:DetachInternetGateway",
        "ec2:DeleteNetworkAcl",
        "ec2:DeleteRoute",
        "ec2:DeleteSecurityGroup",
        "ec2:DeleteSubnet",
        "ec2:DeleteVpc",
        "ec2:DescribeInternetGateways",
        "ec2:DescribeNetworkAcls",
        "ec2:DescribeRouteTables",
        "ec2:DescribeSecurityGroups",
        "ec2:DescribeSubnets",
        "ec2:DescribeVpcs"
      ],
      "Effect": "Allow",
      "Resource": "*"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-NetworkVpc-CustomDeleteDefaultVpcCu-BFBWT9ZTX1Q3"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-NetworkVpc-CustomDeleteDefaultVpcCus-4sN7dcZRRvo9_Inline" {
  name = "Inline"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "ec2:DeleteInternetGateway",
        "ec2:DetachInternetGateway",
        "ec2:DeleteNetworkAcl",
        "ec2:DeleteRoute",
        "ec2:DeleteSecurityGroup",
        "ec2:DeleteSubnet",
        "ec2:DeleteVpc",
        "ec2:DescribeInternetGateways",
        "ec2:DescribeNetworkAcls",
        "ec2:DescribeRouteTables",
        "ec2:DescribeSecurityGroups",
        "ec2:DescribeSubnets",
        "ec2:DescribeVpcs"
      ],
      "Effect": "Allow",
      "Resource": "*"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-NetworkVpc-CustomDeleteDefaultVpcCus-4sN7dcZRRvo9"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-NetworkVpc-CustomDeleteDefaultVpcCus-MwVTgJuMIPaq_Inline" {
  name = "Inline"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "ec2:DeleteInternetGateway",
        "ec2:DetachInternetGateway",
        "ec2:DeleteNetworkAcl",
        "ec2:DeleteRoute",
        "ec2:DeleteSecurityGroup",
        "ec2:DeleteSubnet",
        "ec2:DeleteVpc",
        "ec2:DescribeInternetGateways",
        "ec2:DescribeNetworkAcls",
        "ec2:DescribeRouteTables",
        "ec2:DescribeSecurityGroups",
        "ec2:DescribeSubnets",
        "ec2:DescribeVpcs"
      ],
      "Effect": "Allow",
      "Resource": "*"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-NetworkVpc-CustomDeleteDefaultVpcCus-MwVTgJuMIPaq"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-Operations-CustomSsmGetParameterVal-1IDDAB44X02NM_Inline" {
  name = "Inline"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "ssm:GetParameters",
        "ssm:GetParameter",
        "ssm:DescribeParameters"
      ],
      "Effect": "Allow",
      "Resource": [
        "*"
      ],
      "Sid": "SsmGetParameterActions"
    },
    {
      "Action": [
        "sts:AssumeRole"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:iam::*:role/AWSAccelerator*"
      ],
      "Sid": "StsAssumeRoleActions"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-Operations-CustomSsmGetParameterVal-1IDDAB44X02NM"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-SecurityRe-CustomSsmGetParameterVal-112TJS2KK7SMY_Inline" {
  name = "Inline"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "ssm:GetParameters",
        "ssm:GetParameter",
        "ssm:DescribeParameters"
      ],
      "Effect": "Allow",
      "Resource": [
        "*"
      ],
      "Sid": "SsmGetParameterActions"
    },
    {
      "Action": [
        "sts:AssumeRole"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:iam::*:role/AWSAccelerator*"
      ],
      "Sid": "StsAssumeRoleActions"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-SecurityRe-CustomSsmGetParameterVal-112TJS2KK7SMY"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-SecurityRe-CustomSsmGetParameterVal-1A74AH8DQ2OIM_Inline" {
  name = "Inline"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "ssm:GetParameters",
        "ssm:GetParameter",
        "ssm:DescribeParameters"
      ],
      "Effect": "Allow",
      "Resource": [
        "*"
      ],
      "Sid": "SsmGetParameterActions"
    },
    {
      "Action": [
        "sts:AssumeRole"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:iam::*:role/AWSAccelerator*"
      ],
      "Sid": "StsAssumeRoleActions"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-SecurityRe-CustomSsmGetParameterVal-1A74AH8DQ2OIM"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-SecurityRe-CustomSsmGetParameterVal-1QBOV227BOTRS_Inline" {
  name = "Inline"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "ssm:GetParameters",
        "ssm:GetParameter",
        "ssm:DescribeParameters"
      ],
      "Effect": "Allow",
      "Resource": [
        "*"
      ],
      "Sid": "SsmGetParameterActions"
    },
    {
      "Action": [
        "sts:AssumeRole"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:iam::*:role/AWSAccelerator*"
      ],
      "Sid": "StsAssumeRoleActions"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-SecurityRe-CustomSsmGetParameterVal-1QBOV227BOTRS"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-SecurityRe-CustomSsmGetParameterVal-QNTV4ZRP5T4V_Inline" {
  name = "Inline"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "ssm:GetParameters",
        "ssm:GetParameter",
        "ssm:DescribeParameters"
      ],
      "Effect": "Allow",
      "Resource": [
        "*"
      ],
      "Sid": "SsmGetParameterActions"
    },
    {
      "Action": [
        "sts:AssumeRole"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:iam::*:role/AWSAccelerator*"
      ],
      "Sid": "StsAssumeRoleActions"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-SecurityRe-CustomSsmGetParameterVal-QNTV4ZRP5T4V"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-SecurityRe-CustomSsmGetParameterValu-9wQ5M8RKZlEi_Inline" {
  name = "Inline"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "ssm:GetParameters",
        "ssm:GetParameter",
        "ssm:DescribeParameters"
      ],
      "Effect": "Allow",
      "Resource": [
        "*"
      ],
      "Sid": "SsmGetParameterActions"
    },
    {
      "Action": [
        "sts:AssumeRole"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:iam::*:role/AWSAccelerator*"
      ],
      "Sid": "StsAssumeRoleActions"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-SecurityRe-CustomSsmGetParameterValu-9wQ5M8RKZlEi"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-SecurityRe-CustomSsmGetParameterValu-BljnHxHcfPMn_Inline" {
  name = "Inline"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "ssm:GetParameters",
        "ssm:GetParameter",
        "ssm:DescribeParameters"
      ],
      "Effect": "Allow",
      "Resource": [
        "*"
      ],
      "Sid": "SsmGetParameterActions"
    },
    {
      "Action": [
        "sts:AssumeRole"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:iam::*:role/AWSAccelerator*"
      ],
      "Sid": "StsAssumeRoleActions"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-SecurityRe-CustomSsmGetParameterValu-BljnHxHcfPMn"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-SecurityRe-CustomSsmGetParameterValu-cQ5TkB3PVPLi_Inline" {
  name = "Inline"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "ssm:GetParameters",
        "ssm:GetParameter",
        "ssm:DescribeParameters"
      ],
      "Effect": "Allow",
      "Resource": [
        "*"
      ],
      "Sid": "SsmGetParameterActions"
    },
    {
      "Action": [
        "sts:AssumeRole"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:iam::*:role/AWSAccelerator*"
      ],
      "Sid": "StsAssumeRoleActions"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-SecurityRe-CustomSsmGetParameterValu-cQ5TkB3PVPLi"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-SecurityRe-SecurityHubEventsLogSecu-1378XNT9YSVYK_SecurityHubEventsLogSecurityHubEventsFunctionServiceRoleDefaultPolicy519456B0" {
  name = "SecurityHubEventsLogSecurityHubEventsFunctionServiceRoleDefaultPolicy519456B0"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "logs:CreateLogGroup",
        "logs:CreateLogStream"
      ],
      "Effect": "Allow",
      "Resource": "arn:aws:logs:ap-southeast-2:230760004579:log-group:/AWSAccelerator*"
    },
    {
      "Action": "logs:DescribeLogGroups",
      "Effect": "Allow",
      "Resource": "arn:aws:logs:ap-southeast-2:230760004579:log-group:*"
    },
    {
      "Action": "logs:PutLogEvents",
      "Effect": "Allow",
      "Resource": "arn:aws:logs:ap-southeast-2:230760004579:log-group:/AWSAccelerator*:log-stream:*"
    },
    {
      "Action": "sns:Publish",
      "Effect": "Allow",
      "Resource": "arn:aws:sns:ap-southeast-2:230760004579:aws-accelerator-undefined",
      "Sid": "sns"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-SecurityRe-SecurityHubEventsLogSecu-1378XNT9YSVYK"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-SecurityRe-SecurityHubEventsLogSecu-187V99HFWMKFS_SecurityHubEventsLogSecurityHubEventsFunctionServiceRoleDefaultPolicy519456B0" {
  name = "SecurityHubEventsLogSecurityHubEventsFunctionServiceRoleDefaultPolicy519456B0"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "logs:CreateLogGroup",
        "logs:CreateLogStream"
      ],
      "Effect": "Allow",
      "Resource": "arn:aws:logs:ap-southeast-3:230760004579:log-group:/AWSAccelerator*"
    },
    {
      "Action": "logs:DescribeLogGroups",
      "Effect": "Allow",
      "Resource": "arn:aws:logs:ap-southeast-3:230760004579:log-group:*"
    },
    {
      "Action": "logs:PutLogEvents",
      "Effect": "Allow",
      "Resource": "arn:aws:logs:ap-southeast-3:230760004579:log-group:/AWSAccelerator*:log-stream:*"
    },
    {
      "Action": "sns:Publish",
      "Effect": "Allow",
      "Resource": "arn:aws:sns:ap-southeast-3:230760004579:aws-accelerator-undefined",
      "Sid": "sns"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-SecurityRe-SecurityHubEventsLogSecu-187V99HFWMKFS"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-SecurityRe-SecurityHubEventsLogSecu-1HE0YAZJTCYYF_SecurityHubEventsLogSecurityHubEventsFunctionServiceRoleDefaultPolicy519456B0" {
  name = "SecurityHubEventsLogSecurityHubEventsFunctionServiceRoleDefaultPolicy519456B0"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "logs:CreateLogGroup",
        "logs:CreateLogStream"
      ],
      "Effect": "Allow",
      "Resource": "arn:aws:logs:ap-southeast-1:230760004579:log-group:/AWSAccelerator*"
    },
    {
      "Action": "logs:DescribeLogGroups",
      "Effect": "Allow",
      "Resource": "arn:aws:logs:ap-southeast-1:230760004579:log-group:*"
    },
    {
      "Action": "logs:PutLogEvents",
      "Effect": "Allow",
      "Resource": "arn:aws:logs:ap-southeast-1:230760004579:log-group:/AWSAccelerator*:log-stream:*"
    },
    {
      "Action": "sns:Publish",
      "Effect": "Allow",
      "Resource": "arn:aws:sns:ap-southeast-1:230760004579:aws-accelerator-undefined",
      "Sid": "sns"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-SecurityRe-SecurityHubEventsLogSecu-1HE0YAZJTCYYF"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-SecurityRe-SecurityHubEventsLogSecu-FANPYPKZ9J4H_SecurityHubEventsLogSecurityHubEventsFunctionServiceRoleDefaultPolicy519456B0" {
  name = "SecurityHubEventsLogSecurityHubEventsFunctionServiceRoleDefaultPolicy519456B0"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "logs:CreateLogGroup",
        "logs:CreateLogStream"
      ],
      "Effect": "Allow",
      "Resource": "arn:aws:logs:ap-south-1:230760004579:log-group:/AWSAccelerator*"
    },
    {
      "Action": "logs:DescribeLogGroups",
      "Effect": "Allow",
      "Resource": "arn:aws:logs:ap-south-1:230760004579:log-group:*"
    },
    {
      "Action": "logs:PutLogEvents",
      "Effect": "Allow",
      "Resource": "arn:aws:logs:ap-south-1:230760004579:log-group:/AWSAccelerator*:log-stream:*"
    },
    {
      "Action": "sns:Publish",
      "Effect": "Allow",
      "Resource": "arn:aws:sns:ap-south-1:230760004579:aws-accelerator-undefined",
      "Sid": "sns"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-SecurityRe-SecurityHubEventsLogSecu-FANPYPKZ9J4H"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-SecurityRe-SecurityHubEventsLogSecur-GPc7o3ulAvKe_SecurityHubEventsLogSecurityHubEventsFunctionServiceRoleDefaultPolicy519456B0" {
  name = "SecurityHubEventsLogSecurityHubEventsFunctionServiceRoleDefaultPolicy519456B0"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "logs:CreateLogGroup",
        "logs:CreateLogStream"
      ],
      "Effect": "Allow",
      "Resource": "arn:aws:logs:eu-central-1:230760004579:log-group:/AWSAccelerator*"
    },
    {
      "Action": "logs:DescribeLogGroups",
      "Effect": "Allow",
      "Resource": "arn:aws:logs:eu-central-1:230760004579:log-group:*"
    },
    {
      "Action": "logs:PutLogEvents",
      "Effect": "Allow",
      "Resource": "arn:aws:logs:eu-central-1:230760004579:log-group:/AWSAccelerator*:log-stream:*"
    },
    {
      "Action": "sns:Publish",
      "Effect": "Allow",
      "Resource": "arn:aws:sns:eu-central-1:230760004579:aws-accelerator-undefined",
      "Sid": "sns"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-SecurityRe-SecurityHubEventsLogSecur-GPc7o3ulAvKe"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-SecurityRe-SecurityHubEventsLogSecur-KuL2GWnMNOJs_SecurityHubEventsLogSecurityHubEventsFunctionServiceRoleDefaultPolicy519456B0" {
  name = "SecurityHubEventsLogSecurityHubEventsFunctionServiceRoleDefaultPolicy519456B0"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "logs:CreateLogGroup",
        "logs:CreateLogStream"
      ],
      "Effect": "Allow",
      "Resource": "arn:aws:logs:ap-northeast-1:230760004579:log-group:/AWSAccelerator*"
    },
    {
      "Action": "logs:DescribeLogGroups",
      "Effect": "Allow",
      "Resource": "arn:aws:logs:ap-northeast-1:230760004579:log-group:*"
    },
    {
      "Action": "logs:PutLogEvents",
      "Effect": "Allow",
      "Resource": "arn:aws:logs:ap-northeast-1:230760004579:log-group:/AWSAccelerator*:log-stream:*"
    },
    {
      "Action": "sns:Publish",
      "Effect": "Allow",
      "Resource": "arn:aws:sns:ap-northeast-1:230760004579:aws-accelerator-undefined",
      "Sid": "sns"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-SecurityRe-SecurityHubEventsLogSecur-KuL2GWnMNOJs"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-SecurityRe-SecurityHubEventsLogSecur-USjGEu0rsnjK_SecurityHubEventsLogSecurityHubEventsFunctionServiceRoleDefaultPolicy519456B0" {
  name = "SecurityHubEventsLogSecurityHubEventsFunctionServiceRoleDefaultPolicy519456B0"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "logs:CreateLogGroup",
        "logs:CreateLogStream"
      ],
      "Effect": "Allow",
      "Resource": "arn:aws:logs:us-east-2:230760004579:log-group:/AWSAccelerator*"
    },
    {
      "Action": "logs:DescribeLogGroups",
      "Effect": "Allow",
      "Resource": "arn:aws:logs:us-east-2:230760004579:log-group:*"
    },
    {
      "Action": "logs:PutLogEvents",
      "Effect": "Allow",
      "Resource": "arn:aws:logs:us-east-2:230760004579:log-group:/AWSAccelerator*:log-stream:*"
    },
    {
      "Action": "sns:Publish",
      "Effect": "Allow",
      "Resource": "arn:aws:sns:us-east-2:230760004579:aws-accelerator-undefined",
      "Sid": "sns"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-SecurityRe-SecurityHubEventsLogSecur-USjGEu0rsnjK"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-SecuritySt-CustomIamUpdateAccountPa-1WNYTKZNNN3X0_Inline" {
  name = "Inline"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "iam:UpdateAccountPasswordPolicy"
      ],
      "Effect": "Allow",
      "Resource": "*"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-SecuritySt-CustomIamUpdateAccountPa-1WNYTKZNNN3X0"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-SecuritySt-CustomSecurityHubBatchEn-19K4871GNBP7L_Inline" {
  name = "Inline"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "securityhub:BatchDisableStandards",
        "securityhub:BatchEnableStandards",
        "securityhub:DescribeStandards",
        "securityhub:DescribeStandardsControls",
        "securityhub:EnableSecurityHub",
        "securityhub:GetEnabledStandards",
        "securityhub:UpdateStandardsControl"
      ],
      "Effect": "Allow",
      "Resource": "*",
      "Sid": "SecurityHubCreateMembersTaskSecurityHubActions"
    },
    {
      "Action": [
        "iam:CreateServiceLinkedRole"
      ],
      "Condition": {
        "StringLike": {
          "iam:AWSServiceName": "securityhub.amazonaws.com"
        }
      },
      "Effect": "Allow",
      "Resource": "*",
      "Sid": "SecurityHubServiceLinkedRole"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-SecuritySt-CustomSecurityHubBatchEn-19K4871GNBP7L"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-SecuritySt-CustomSecurityHubBatchEn-1EA7A3S17U4RF_Inline" {
  name = "Inline"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "securityhub:BatchDisableStandards",
        "securityhub:BatchEnableStandards",
        "securityhub:DescribeStandards",
        "securityhub:DescribeStandardsControls",
        "securityhub:EnableSecurityHub",
        "securityhub:GetEnabledStandards",
        "securityhub:UpdateStandardsControl"
      ],
      "Effect": "Allow",
      "Resource": "*",
      "Sid": "SecurityHubCreateMembersTaskSecurityHubActions"
    },
    {
      "Action": [
        "iam:CreateServiceLinkedRole"
      ],
      "Condition": {
        "StringLike": {
          "iam:AWSServiceName": "securityhub.amazonaws.com"
        }
      },
      "Effect": "Allow",
      "Resource": "*",
      "Sid": "SecurityHubServiceLinkedRole"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-SecuritySt-CustomSecurityHubBatchEn-1EA7A3S17U4RF"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-SecuritySt-CustomSecurityHubBatchEn-1OO331LQ0VB9H_Inline" {
  name = "Inline"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "securityhub:BatchDisableStandards",
        "securityhub:BatchEnableStandards",
        "securityhub:DescribeStandards",
        "securityhub:DescribeStandardsControls",
        "securityhub:EnableSecurityHub",
        "securityhub:GetEnabledStandards",
        "securityhub:UpdateStandardsControl"
      ],
      "Effect": "Allow",
      "Resource": "*",
      "Sid": "SecurityHubCreateMembersTaskSecurityHubActions"
    },
    {
      "Action": [
        "iam:CreateServiceLinkedRole"
      ],
      "Condition": {
        "StringLike": {
          "iam:AWSServiceName": "securityhub.amazonaws.com"
        }
      },
      "Effect": "Allow",
      "Resource": "*",
      "Sid": "SecurityHubServiceLinkedRole"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-SecuritySt-CustomSecurityHubBatchEn-1OO331LQ0VB9H"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-SecuritySt-CustomSecurityHubBatchEn-VGIQ0W9VDIMX_Inline" {
  name = "Inline"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "securityhub:BatchDisableStandards",
        "securityhub:BatchEnableStandards",
        "securityhub:DescribeStandards",
        "securityhub:DescribeStandardsControls",
        "securityhub:EnableSecurityHub",
        "securityhub:GetEnabledStandards",
        "securityhub:UpdateStandardsControl"
      ],
      "Effect": "Allow",
      "Resource": "*",
      "Sid": "SecurityHubCreateMembersTaskSecurityHubActions"
    },
    {
      "Action": [
        "iam:CreateServiceLinkedRole"
      ],
      "Condition": {
        "StringLike": {
          "iam:AWSServiceName": "securityhub.amazonaws.com"
        }
      },
      "Effect": "Allow",
      "Resource": "*",
      "Sid": "SecurityHubServiceLinkedRole"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-SecuritySt-CustomSecurityHubBatchEn-VGIQ0W9VDIMX"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-SecuritySt-CustomSecurityHubBatchEna-MXIKSSHWPKj9_Inline" {
  name = "Inline"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "securityhub:BatchDisableStandards",
        "securityhub:BatchEnableStandards",
        "securityhub:DescribeStandards",
        "securityhub:DescribeStandardsControls",
        "securityhub:EnableSecurityHub",
        "securityhub:GetEnabledStandards",
        "securityhub:UpdateStandardsControl"
      ],
      "Effect": "Allow",
      "Resource": "*",
      "Sid": "SecurityHubCreateMembersTaskSecurityHubActions"
    },
    {
      "Action": [
        "iam:CreateServiceLinkedRole"
      ],
      "Condition": {
        "StringLike": {
          "iam:AWSServiceName": "securityhub.amazonaws.com"
        }
      },
      "Effect": "Allow",
      "Resource": "*",
      "Sid": "SecurityHubServiceLinkedRole"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-SecuritySt-CustomSecurityHubBatchEna-MXIKSSHWPKj9"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-SecuritySt-CustomSecurityHubBatchEna-ms3R7t9nIq8K_Inline" {
  name = "Inline"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "securityhub:BatchDisableStandards",
        "securityhub:BatchEnableStandards",
        "securityhub:DescribeStandards",
        "securityhub:DescribeStandardsControls",
        "securityhub:EnableSecurityHub",
        "securityhub:GetEnabledStandards",
        "securityhub:UpdateStandardsControl"
      ],
      "Effect": "Allow",
      "Resource": "*",
      "Sid": "SecurityHubCreateMembersTaskSecurityHubActions"
    },
    {
      "Action": [
        "iam:CreateServiceLinkedRole"
      ],
      "Condition": {
        "StringLike": {
          "iam:AWSServiceName": "securityhub.amazonaws.com"
        }
      },
      "Effect": "Allow",
      "Resource": "*",
      "Sid": "SecurityHubServiceLinkedRole"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-SecuritySt-CustomSecurityHubBatchEna-ms3R7t9nIq8K"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-SecuritySt-CustomSsmGetParameterVal-1C4FFPVDU618C_Inline" {
  name = "Inline"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "ssm:GetParameters",
        "ssm:GetParameter",
        "ssm:DescribeParameters"
      ],
      "Effect": "Allow",
      "Resource": [
        "*"
      ],
      "Sid": "SsmGetParameterActions"
    },
    {
      "Action": [
        "sts:AssumeRole"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:iam::*:role/AWSAccelerator*"
      ],
      "Sid": "StsAssumeRoleActions"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-SecuritySt-CustomSsmGetParameterVal-1C4FFPVDU618C"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-SecuritySt-CustomSsmGetParameterVal-1VZZPC3KL4RY6_Inline" {
  name = "Inline"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "ssm:GetParameters",
        "ssm:GetParameter",
        "ssm:DescribeParameters"
      ],
      "Effect": "Allow",
      "Resource": [
        "*"
      ],
      "Sid": "SsmGetParameterActions"
    },
    {
      "Action": [
        "sts:AssumeRole"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:iam::*:role/AWSAccelerator*"
      ],
      "Sid": "StsAssumeRoleActions"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-SecuritySt-CustomSsmGetParameterVal-1VZZPC3KL4RY6"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-SecuritySt-CustomSsmGetParameterVal-C7EYARWEYYKO_Inline" {
  name = "Inline"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "ssm:GetParameters",
        "ssm:GetParameter",
        "ssm:DescribeParameters"
      ],
      "Effect": "Allow",
      "Resource": [
        "*"
      ],
      "Sid": "SsmGetParameterActions"
    },
    {
      "Action": [
        "sts:AssumeRole"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:iam::*:role/AWSAccelerator*"
      ],
      "Sid": "StsAssumeRoleActions"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-SecuritySt-CustomSsmGetParameterVal-C7EYARWEYYKO"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-SecuritySt-CustomSsmGetParameterVal-DGPWD6PW23UI_Inline" {
  name = "Inline"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "ssm:GetParameters",
        "ssm:GetParameter",
        "ssm:DescribeParameters"
      ],
      "Effect": "Allow",
      "Resource": [
        "*"
      ],
      "Sid": "SsmGetParameterActions"
    },
    {
      "Action": [
        "sts:AssumeRole"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:iam::*:role/AWSAccelerator*"
      ],
      "Sid": "StsAssumeRoleActions"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-SecuritySt-CustomSsmGetParameterVal-DGPWD6PW23UI"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-SecuritySt-CustomSsmGetParameterVal-Y6HTOZUVO6J3_Inline" {
  name = "Inline"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "ssm:GetParameters",
        "ssm:GetParameter",
        "ssm:DescribeParameters"
      ],
      "Effect": "Allow",
      "Resource": [
        "*"
      ],
      "Sid": "SsmGetParameterActions"
    },
    {
      "Action": [
        "sts:AssumeRole"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:iam::*:role/AWSAccelerator*"
      ],
      "Sid": "StsAssumeRoleActions"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-SecuritySt-CustomSsmGetParameterVal-Y6HTOZUVO6J3"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-SecuritySt-CustomSsmGetParameterValu-1VgtbjdOFGXL_Inline" {
  name = "Inline"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "ssm:GetParameters",
        "ssm:GetParameter",
        "ssm:DescribeParameters"
      ],
      "Effect": "Allow",
      "Resource": [
        "*"
      ],
      "Sid": "SsmGetParameterActions"
    },
    {
      "Action": [
        "sts:AssumeRole"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:iam::*:role/AWSAccelerator*"
      ],
      "Sid": "StsAssumeRoleActions"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-SecuritySt-CustomSsmGetParameterValu-1VgtbjdOFGXL"
}

resource "aws_iam_role_policy" "tfer--AWSAccelerator-SecuritySt-CustomSsmGetParameterValu-HtRDnGeJo4Mu_Inline" {
  name = "Inline"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "ssm:GetParameters",
        "ssm:GetParameter",
        "ssm:DescribeParameters"
      ],
      "Effect": "Allow",
      "Resource": [
        "*"
      ],
      "Sid": "SsmGetParameterActions"
    },
    {
      "Action": [
        "sts:AssumeRole"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:iam::*:role/AWSAccelerator*"
      ],
      "Sid": "StsAssumeRoleActions"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSAccelerator-SecuritySt-CustomSsmGetParameterValu-HtRDnGeJo4Mu"
}

resource "aws_iam_role_policy" "tfer--AWSReservedSSO_Admin_VPNOnlyAccess_663ea08cd3450c9d_AwsSSOInlinePolicy" {
  name = "AwsSSOInlinePolicy"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": "*",
      "Condition": {
        "NotIpAddress": {
          "aws:SourceIp": [
            "13.204.122.76/32",
            "13.204.124.129/32"
          ]
        }
      },
      "Effect": "Deny",
      "Resource": "*",
      "Sid": "RestrictToVPNIPs"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSReservedSSO_Admin_VPNOnlyAccess_663ea08cd3450c9d"
}

resource "aws_iam_role_policy" "tfer--AWSReservedSSO_SDPL_CMS_Developer_PermissionSet_2fe4e1af81e67cc3_AwsSSOInlinePolicy" {
  name = "AwsSSOInlinePolicy"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "codebuild:*"
      ],
      "Effect": "Allow",
      "Resource": [
        "*",
        "*"
      ],
      "Sid": "Statement1"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSReservedSSO_SDPL_CMS_Developer_PermissionSet_2fe4e1af81e67cc3"
}

resource "aws_iam_role_policy" "tfer--AWSReservedSSO_VA2PT-ReadOnlyAccess_1abce75e45039264_AwsSSOInlinePolicy" {
  name = "AwsSSOInlinePolicy"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "ec2:DescribeTransitGateways",
        "apigateway:*",
        "cloudfront:*",
        "securityhub:*"
      ],
      "Effect": "Allow",
      "Resource": [
        "*",
        "*"
      ],
      "Sid": "Statement1"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSReservedSSO_VA2PT-ReadOnlyAccess_1abce75e45039264"
}

resource "aws_iam_role_policy" "tfer--AWSReservedSSO_sd-agl-developer-access_7aa0f6f4ba8860d0_AwsSSOInlinePolicy" {
  name = "AwsSSOInlinePolicy"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "ssm:*",
        "cognito-idp:ListUserPools",
        "cognito-idp:ListUsers",
        "cognito-idp:ListUsersInGroup",
        "cognito-idp:ListUserPoolClients",
        "cognito-idp:ListUserImportJobs",
        "cognito-idp:ListTagsForResource",
        "cognito-idp:ListResourcesForWebACL",
        "cognito-idp:ListResourceServers",
        "cognito-idp:ListIdentityProviders",
        "cognito-idp:ListGroups",
        "cognito-idp:ListDevices",
        "cognito-idp:AdminListGroupsForUser",
        "cognito-idp:AdminListDevices",
        "cognito-idp:*",
        "ses:*",
        "ec2:*",
        "apigateway:*",
        "lambda:*",
        "logs:*",
        "ecr:*"
      ],
      "Effect": "Allow",
      "Resource": [
        "*",
        "*",
        "*",
        "*",
        "*",
        "*",
        "*"
      ],
      "Sid": "Statement4"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSReservedSSO_sd-agl-developer-access_7aa0f6f4ba8860d0"
}

resource "aws_iam_role_policy" "tfer--AWSReservedSSO_sd-agl-lqs-developer-access_6276d2b55bafb4de_AwsSSOInlinePolicy" {
  name = "AwsSSOInlinePolicy"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "secretsmanager:*",
        "cloudformation:CreateChangeSet",
        "cloudformation:DescribeChangeSet",
        "cloudformation:DescribeStackResource",
        "cloudformation:DescribeStacks",
        "cloudformation:ExecuteChangeSet",
        "ec2:DescribeSecurityGroups",
        "ec2:DescribeSubnets",
        "ec2:DescribeVpcs",
        "kms:DescribeKey",
        "kms:ListAliases",
        "kms:ListKeys",
        "rds:DescribeDBClusters",
        "rds:DescribeDBInstances",
        "redshift:DescribeClusters",
        "tag:GetResources",
        "ses:*",
        "ecr:*",
        "events:*",
        "access-analyzer:*",
        "ecs:*",
        "scheduler:*",
        "ssm:*",
        "docdb-elastic:*",
        "iam:PutRolePolicy",
        "iam:PassRole",
        "iam:UpdateAssumeRolePolicy",
        "iam:CreateRole",
        "iam:*",
        "lambda:ListFunctions",
        "elasticache:*",
        "redshift-serverless:*",
        "waf-regional:*",
        "wafv2:*",
        "states:*"
      ],
      "Effect": "Allow",
      "Resource": [
        "*",
        "*",
        "*",
        "*",
        "*",
        "*",
        "*",
        "*",
        "*",
        "*",
        "*",
        "*",
        "*",
        "*"
      ]
    },
    {
      "Action": [
        "lambda:AddPermission",
        "lambda:CreateFunction",
        "lambda:GetFunction",
        "lambda:InvokeFunction",
        "lambda:UpdateFunctionConfiguration"
      ],
      "Effect": "Allow",
      "Resource": "arn:aws:lambda:*:*:function:SecretsManager*"
    },
    {
      "Action": [
        "serverlessrepo:CreateCloudFormationChangeSet",
        "serverlessrepo:GetApplication"
      ],
      "Effect": "Allow",
      "Resource": "arn:aws:serverlessrepo:*:*:applications/SecretsManager*"
    },
    {
      "Action": [
        "s3:GetObject"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:s3:::awsserverlessrepo-changesets*",
        "arn:aws:s3:::secrets-manager-rotation-apps-*/*"
      ]
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "AWSReservedSSO_sd-agl-lqs-developer-access_6276d2b55bafb4de"
}

resource "aws_iam_role_policy" "tfer--Lambda-EC2-Start-Stop_EC2-Start-stop" {
  name = "EC2-Start-stop"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "ec2:Start*",
        "ec2:Stop*"
      ],
      "Effect": "Allow",
      "Resource": "*",
      "Sid": "VisualEditor0"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "Lambda-EC2-Start-Stop"
}

resource "aws_iam_role_policy" "tfer--StackSet-CustomControlTow-TransitNetworkEventDeliv-1UIYE8S0BL484_TransitNetworkEventBusDeliveryRolePolicy" {
  name = "TransitNetworkEventBusDeliveryRolePolicy"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "events:PutEvents"
      ],
      "Effect": "Allow",
      "Resource": "arn:aws:events:ap-southeast-3:505318306518:event-bus/STNO-EventBridge"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "StackSet-CustomControlTow-TransitNetworkEventDeliv-1UIYE8S0BL484"
}

resource "aws_iam_role_policy" "tfer--TransitNetworkExecutionRole-ap-southeast-3_TransitNetworkExecutionPolicy" {
  name = "TransitNetworkExecutionPolicy"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "ec2:CreateTransitGatewayRoute",
        "ec2:DeleteTransitGatewayRoute",
        "ec2:ModifyTransitGatewayVpcAttachment",
        "ec2:CreateTransitGatewayVpcAttachment",
        "ec2:DeleteTransitGatewayVpcAttachment",
        "ec2:CreateRoute",
        "ec2:DeleteRoute",
        "ec2:CreateTags"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:ec2:ap-southeast-3:230760004579:transit-gateway-route-table/*",
        "arn:aws:ec2:ap-southeast-3:230760004579:transit-gateway-attachment/*",
        "arn:aws:ec2:ap-southeast-3:230760004579:vpc/*",
        "arn:aws:ec2:ap-southeast-3:230760004579:subnet/*",
        "arn:aws:ec2:ap-southeast-3:230760004579:route-table/*",
        "arn:aws:ec2:ap-southeast-3:505318306518:transit-gateway/*"
      ]
    },
    {
      "Action": [
        "ec2:CreateRoute",
        "ec2:DeleteRoute",
        "ec2:CreateTags"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:ec2:ap-southeast-3:230760004579:vpc/*",
        "arn:aws:ec2:ap-southeast-3:230760004579:subnet/*",
        "arn:aws:ec2:ap-southeast-3:230760004579:route-table/*"
      ]
    },
    {
      "Action": [
        "ec2:DescribeTransitGatewayVpcAttachments",
        "ec2:DescribeTransitGatewayAttachments",
        "ec2:DescribeTransitGatewayRouteTables",
        "ec2:DescribeVpcs",
        "ec2:DescribeRegions",
        "ec2:DescribeSubnets",
        "ec2:DescribeRouteTables"
      ],
      "Effect": "Allow",
      "Resource": "*"
    },
    {
      "Action": [
        "ram:GetResourceShareInvitations"
      ],
      "Effect": "Allow",
      "Resource": "*"
    },
    {
      "Action": [
        "ram:AcceptResourceShareInvitation"
      ],
      "Effect": "Allow",
      "Resource": "arn:aws:ram:ap-southeast-3:505318306518:resource-share-invitation/*"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "TransitNetworkExecutionRole-ap-southeast-3"
}

resource "aws_iam_role_policy" "tfer--VA2PT-Read-only-access_ec2-Describe-Instances" {
  name = "ec2-Describe-Instances"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": "ec2:DescribeInstances",
      "Effect": "Allow",
      "Resource": "*"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "VA2PT-Read-only-access"
}

resource "aws_iam_role_policy" "tfer--aws-controltower-ForwardSnsNotificationRole_sns" {
  name = "sns"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "sns:publish"
      ],
      "Effect": "Allow",
      "Resource": "arn:aws:sns:*:962410281208:aws-controltower-AggregateSecurityNotifications"
    }
  ]
}
POLICY

  role = "aws-controltower-ForwardSnsNotificationRole"
}

resource "aws_iam_role_policy" "tfer--bitbucket-build-role_code-star" {
  name = "code-star"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": "codestar-connections:UseConnection",
      "Effect": "Allow",
      "Resource": "arn:aws:codeconnections:ap-southeast-1:230760004579:connection/f19bdcfa-07b9-43da-9581-1e57bc407209"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "bitbucket-build-role"
}

resource "aws_iam_role_policy" "tfer--bitbucket-build-role_ecr-push" {
  name = "ecr-push"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "ecr:GetAuthorizationToken"
      ],
      "Effect": "Allow",
      "Resource": "*"
    },
    {
      "Action": [
        "ecr:BatchCheckLayerAvailability",
        "ecr:CompleteLayerUpload",
        "ecr:GetDownloadUrlForLayer",
        "ecr:InitiateLayerUpload",
        "ecr:PutImage",
        "ecr:UploadLayerPart"
      ],
      "Effect": "Allow",
      "Resource": "arn:aws:ecr:ap-southeast-3:230760004579:repository/*"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "bitbucket-build-role"
}

resource "aws_iam_role_policy" "tfer--cdk-accel-deploy-role-230760004579-ap-northeast-1_PipelineCrossAccountArtifactsKey6069D325" {
  name = "PipelineCrossAccountArtifactsKey6069D325"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "kms:Decrypt",
        "kms:DescribeKey",
        "kms:Encrypt",
        "kms:ReEncrypt*",
        "kms:GenerateDataKey*"
      ],
      "Condition": {
        "StringEquals": {
          "kms:ViaService": "s3.ap-northeast-1.amazonaws.com"
        }
      },
      "Effect": "Allow",
      "Resource": [
        "arn:aws:kms:*:856463869815:*"
      ],
      "Sid": "PipelineCrossAccountArtifactsKey"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "cdk-accel-deploy-role-230760004579-ap-northeast-1"
}

resource "aws_iam_role_policy" "tfer--cdk-accel-deploy-role-230760004579-ap-northeast-1_default" {
  name = "default"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "cloudformation:CreateChangeSet",
        "cloudformation:DeleteChangeSet",
        "cloudformation:DescribeChangeSet",
        "cloudformation:DescribeStacks",
        "cloudformation:ExecuteChangeSet",
        "cloudformation:CreateStack",
        "cloudformation:UpdateStack"
      ],
      "Effect": "Allow",
      "Resource": "*",
      "Sid": "CloudFormationPermissions"
    },
    {
      "Action": [
        "s3:GetObject*",
        "s3:GetBucket*",
        "s3:List*",
        "s3:Abort*",
        "s3:DeleteObject*",
        "s3:PutObject*"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:s3:::cdk-accel-assets-856463869815-ap-northeast-1",
        "arn:aws:s3:::cdk-accel-assets-856463869815-ap-northeast-1/*"
      ],
      "Sid": "PipelineCrossAccountArtifactsBucket"
    },
    {
      "Action": "iam:PassRole",
      "Effect": "Allow",
      "Resource": "arn:aws:iam::230760004579:role/cdk-accel-cfn-exec-role-230760004579-ap-northeast-1",
      "Sid": "CliPermissions"
    },
    {
      "Action": [
        "cloudformation:DescribeStackEvents",
        "cloudformation:GetTemplate",
        "cloudformation:DeleteStack",
        "cloudformation:UpdateTerminationProtection",
        "sts:GetCallerIdentity"
      ],
      "Effect": "Allow",
      "Resource": "*",
      "Sid": "CfnPermissions"
    },
    {
      "Action": [
        "s3:GetObject*",
        "s3:GetBucket*",
        "s3:List*"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:s3:::cdk-accel-assets-856463869815-ap-northeast-1",
        "arn:aws:s3:::cdk-accel-assets-856463869815-ap-northeast-1/*"
      ],
      "Sid": "CliStagingBucket"
    },
    {
      "Action": "ssm:GetParameter",
      "Effect": "Allow",
      "Resource": "arn:aws:ssm:ap-northeast-1:230760004579:parameter/cdk-bootstrap/accel/version",
      "Sid": "ReadVersion"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "cdk-accel-deploy-role-230760004579-ap-northeast-1"
}

resource "aws_iam_role_policy" "tfer--cdk-accel-deploy-role-230760004579-ap-south-1_PipelineCrossAccountArtifactsKey6069D325" {
  name = "PipelineCrossAccountArtifactsKey6069D325"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "kms:Decrypt",
        "kms:DescribeKey",
        "kms:Encrypt",
        "kms:ReEncrypt*",
        "kms:GenerateDataKey*"
      ],
      "Condition": {
        "StringEquals": {
          "kms:ViaService": "s3.ap-south-1.amazonaws.com"
        }
      },
      "Effect": "Allow",
      "Resource": [
        "arn:aws:kms:*:856463869815:*"
      ],
      "Sid": "PipelineCrossAccountArtifactsKey"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "cdk-accel-deploy-role-230760004579-ap-south-1"
}

resource "aws_iam_role_policy" "tfer--cdk-accel-deploy-role-230760004579-ap-south-1_default" {
  name = "default"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "cloudformation:CreateChangeSet",
        "cloudformation:DeleteChangeSet",
        "cloudformation:DescribeChangeSet",
        "cloudformation:DescribeStacks",
        "cloudformation:ExecuteChangeSet",
        "cloudformation:CreateStack",
        "cloudformation:UpdateStack"
      ],
      "Effect": "Allow",
      "Resource": "*",
      "Sid": "CloudFormationPermissions"
    },
    {
      "Action": [
        "s3:GetObject*",
        "s3:GetBucket*",
        "s3:List*",
        "s3:Abort*",
        "s3:DeleteObject*",
        "s3:PutObject*"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:s3:::cdk-accel-assets-856463869815-ap-south-1",
        "arn:aws:s3:::cdk-accel-assets-856463869815-ap-south-1/*"
      ],
      "Sid": "PipelineCrossAccountArtifactsBucket"
    },
    {
      "Action": "iam:PassRole",
      "Effect": "Allow",
      "Resource": "arn:aws:iam::230760004579:role/cdk-accel-cfn-exec-role-230760004579-ap-south-1",
      "Sid": "CliPermissions"
    },
    {
      "Action": [
        "cloudformation:DescribeStackEvents",
        "cloudformation:GetTemplate",
        "cloudformation:DeleteStack",
        "cloudformation:UpdateTerminationProtection",
        "sts:GetCallerIdentity"
      ],
      "Effect": "Allow",
      "Resource": "*",
      "Sid": "CfnPermissions"
    },
    {
      "Action": [
        "s3:GetObject*",
        "s3:GetBucket*",
        "s3:List*"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:s3:::cdk-accel-assets-856463869815-ap-south-1",
        "arn:aws:s3:::cdk-accel-assets-856463869815-ap-south-1/*"
      ],
      "Sid": "CliStagingBucket"
    },
    {
      "Action": "ssm:GetParameter",
      "Effect": "Allow",
      "Resource": "arn:aws:ssm:ap-south-1:230760004579:parameter/cdk-bootstrap/accel/version",
      "Sid": "ReadVersion"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "cdk-accel-deploy-role-230760004579-ap-south-1"
}

resource "aws_iam_role_policy" "tfer--cdk-accel-deploy-role-230760004579-ap-southeast-1_PipelineCrossAccountArtifactsKey6069D325" {
  name = "PipelineCrossAccountArtifactsKey6069D325"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "kms:Decrypt",
        "kms:DescribeKey",
        "kms:Encrypt",
        "kms:ReEncrypt*",
        "kms:GenerateDataKey*"
      ],
      "Condition": {
        "StringEquals": {
          "kms:ViaService": "s3.ap-southeast-1.amazonaws.com"
        }
      },
      "Effect": "Allow",
      "Resource": [
        "arn:aws:kms:*:856463869815:*"
      ],
      "Sid": "PipelineCrossAccountArtifactsKey"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "cdk-accel-deploy-role-230760004579-ap-southeast-1"
}

resource "aws_iam_role_policy" "tfer--cdk-accel-deploy-role-230760004579-ap-southeast-1_default" {
  name = "default"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "cloudformation:CreateChangeSet",
        "cloudformation:DeleteChangeSet",
        "cloudformation:DescribeChangeSet",
        "cloudformation:DescribeStacks",
        "cloudformation:ExecuteChangeSet",
        "cloudformation:CreateStack",
        "cloudformation:UpdateStack"
      ],
      "Effect": "Allow",
      "Resource": "*",
      "Sid": "CloudFormationPermissions"
    },
    {
      "Action": [
        "s3:GetObject*",
        "s3:GetBucket*",
        "s3:List*",
        "s3:Abort*",
        "s3:DeleteObject*",
        "s3:PutObject*"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:s3:::cdk-accel-assets-856463869815-ap-southeast-1",
        "arn:aws:s3:::cdk-accel-assets-856463869815-ap-southeast-1/*"
      ],
      "Sid": "PipelineCrossAccountArtifactsBucket"
    },
    {
      "Action": "iam:PassRole",
      "Effect": "Allow",
      "Resource": "arn:aws:iam::230760004579:role/cdk-accel-cfn-exec-role-230760004579-ap-southeast-1",
      "Sid": "CliPermissions"
    },
    {
      "Action": [
        "cloudformation:DescribeStackEvents",
        "cloudformation:GetTemplate",
        "cloudformation:DeleteStack",
        "cloudformation:UpdateTerminationProtection",
        "sts:GetCallerIdentity"
      ],
      "Effect": "Allow",
      "Resource": "*",
      "Sid": "CfnPermissions"
    },
    {
      "Action": [
        "s3:GetObject*",
        "s3:GetBucket*",
        "s3:List*"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:s3:::cdk-accel-assets-856463869815-ap-southeast-1",
        "arn:aws:s3:::cdk-accel-assets-856463869815-ap-southeast-1/*"
      ],
      "Sid": "CliStagingBucket"
    },
    {
      "Action": "ssm:GetParameter",
      "Effect": "Allow",
      "Resource": "arn:aws:ssm:ap-southeast-1:230760004579:parameter/cdk-bootstrap/accel/version",
      "Sid": "ReadVersion"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "cdk-accel-deploy-role-230760004579-ap-southeast-1"
}

resource "aws_iam_role_policy" "tfer--cdk-accel-deploy-role-230760004579-ap-southeast-2_PipelineCrossAccountArtifactsKey6069D325" {
  name = "PipelineCrossAccountArtifactsKey6069D325"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "kms:Decrypt",
        "kms:DescribeKey",
        "kms:Encrypt",
        "kms:ReEncrypt*",
        "kms:GenerateDataKey*"
      ],
      "Condition": {
        "StringEquals": {
          "kms:ViaService": "s3.ap-southeast-2.amazonaws.com"
        }
      },
      "Effect": "Allow",
      "Resource": [
        "arn:aws:kms:*:856463869815:*"
      ],
      "Sid": "PipelineCrossAccountArtifactsKey"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "cdk-accel-deploy-role-230760004579-ap-southeast-2"
}

resource "aws_iam_role_policy" "tfer--cdk-accel-deploy-role-230760004579-ap-southeast-2_default" {
  name = "default"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "cloudformation:CreateChangeSet",
        "cloudformation:DeleteChangeSet",
        "cloudformation:DescribeChangeSet",
        "cloudformation:DescribeStacks",
        "cloudformation:ExecuteChangeSet",
        "cloudformation:CreateStack",
        "cloudformation:UpdateStack"
      ],
      "Effect": "Allow",
      "Resource": "*",
      "Sid": "CloudFormationPermissions"
    },
    {
      "Action": [
        "s3:GetObject*",
        "s3:GetBucket*",
        "s3:List*",
        "s3:Abort*",
        "s3:DeleteObject*",
        "s3:PutObject*"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:s3:::cdk-accel-assets-856463869815-ap-southeast-2",
        "arn:aws:s3:::cdk-accel-assets-856463869815-ap-southeast-2/*"
      ],
      "Sid": "PipelineCrossAccountArtifactsBucket"
    },
    {
      "Action": "iam:PassRole",
      "Effect": "Allow",
      "Resource": "arn:aws:iam::230760004579:role/cdk-accel-cfn-exec-role-230760004579-ap-southeast-2",
      "Sid": "CliPermissions"
    },
    {
      "Action": [
        "cloudformation:DescribeStackEvents",
        "cloudformation:GetTemplate",
        "cloudformation:DeleteStack",
        "cloudformation:UpdateTerminationProtection",
        "sts:GetCallerIdentity"
      ],
      "Effect": "Allow",
      "Resource": "*",
      "Sid": "CfnPermissions"
    },
    {
      "Action": [
        "s3:GetObject*",
        "s3:GetBucket*",
        "s3:List*"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:s3:::cdk-accel-assets-856463869815-ap-southeast-2",
        "arn:aws:s3:::cdk-accel-assets-856463869815-ap-southeast-2/*"
      ],
      "Sid": "CliStagingBucket"
    },
    {
      "Action": "ssm:GetParameter",
      "Effect": "Allow",
      "Resource": "arn:aws:ssm:ap-southeast-2:230760004579:parameter/cdk-bootstrap/accel/version",
      "Sid": "ReadVersion"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "cdk-accel-deploy-role-230760004579-ap-southeast-2"
}

resource "aws_iam_role_policy" "tfer--cdk-accel-deploy-role-230760004579-ap-southeast-3_PipelineCrossAccountArtifactsKey6069D325" {
  name = "PipelineCrossAccountArtifactsKey6069D325"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "kms:Decrypt",
        "kms:DescribeKey",
        "kms:Encrypt",
        "kms:ReEncrypt*",
        "kms:GenerateDataKey*"
      ],
      "Condition": {
        "StringEquals": {
          "kms:ViaService": "s3.ap-southeast-3.amazonaws.com"
        }
      },
      "Effect": "Allow",
      "Resource": [
        "arn:aws:kms:*:856463869815:*"
      ],
      "Sid": "PipelineCrossAccountArtifactsKey"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "cdk-accel-deploy-role-230760004579-ap-southeast-3"
}

resource "aws_iam_role_policy" "tfer--cdk-accel-deploy-role-230760004579-ap-southeast-3_default" {
  name = "default"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "cloudformation:CreateChangeSet",
        "cloudformation:DeleteChangeSet",
        "cloudformation:DescribeChangeSet",
        "cloudformation:DescribeStacks",
        "cloudformation:ExecuteChangeSet",
        "cloudformation:CreateStack",
        "cloudformation:UpdateStack"
      ],
      "Effect": "Allow",
      "Resource": "*",
      "Sid": "CloudFormationPermissions"
    },
    {
      "Action": [
        "s3:GetObject*",
        "s3:GetBucket*",
        "s3:List*",
        "s3:Abort*",
        "s3:DeleteObject*",
        "s3:PutObject*"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:s3:::cdk-accel-assets-856463869815-ap-southeast-3",
        "arn:aws:s3:::cdk-accel-assets-856463869815-ap-southeast-3/*"
      ],
      "Sid": "PipelineCrossAccountArtifactsBucket"
    },
    {
      "Action": "iam:PassRole",
      "Effect": "Allow",
      "Resource": "arn:aws:iam::230760004579:role/cdk-accel-cfn-exec-role-230760004579-ap-southeast-3",
      "Sid": "CliPermissions"
    },
    {
      "Action": [
        "cloudformation:DescribeStackEvents",
        "cloudformation:GetTemplate",
        "cloudformation:DeleteStack",
        "cloudformation:UpdateTerminationProtection",
        "sts:GetCallerIdentity"
      ],
      "Effect": "Allow",
      "Resource": "*",
      "Sid": "CfnPermissions"
    },
    {
      "Action": [
        "s3:GetObject*",
        "s3:GetBucket*",
        "s3:List*"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:s3:::cdk-accel-assets-856463869815-ap-southeast-3",
        "arn:aws:s3:::cdk-accel-assets-856463869815-ap-southeast-3/*"
      ],
      "Sid": "CliStagingBucket"
    },
    {
      "Action": "ssm:GetParameter",
      "Effect": "Allow",
      "Resource": "arn:aws:ssm:ap-southeast-3:230760004579:parameter/cdk-bootstrap/accel/version",
      "Sid": "ReadVersion"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "cdk-accel-deploy-role-230760004579-ap-southeast-3"
}

resource "aws_iam_role_policy" "tfer--cdk-accel-deploy-role-230760004579-eu-central-1_PipelineCrossAccountArtifactsKey6069D325" {
  name = "PipelineCrossAccountArtifactsKey6069D325"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "kms:Decrypt",
        "kms:DescribeKey",
        "kms:Encrypt",
        "kms:ReEncrypt*",
        "kms:GenerateDataKey*"
      ],
      "Condition": {
        "StringEquals": {
          "kms:ViaService": "s3.eu-central-1.amazonaws.com"
        }
      },
      "Effect": "Allow",
      "Resource": [
        "arn:aws:kms:*:856463869815:*"
      ],
      "Sid": "PipelineCrossAccountArtifactsKey"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "cdk-accel-deploy-role-230760004579-eu-central-1"
}

resource "aws_iam_role_policy" "tfer--cdk-accel-deploy-role-230760004579-eu-central-1_default" {
  name = "default"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "cloudformation:CreateChangeSet",
        "cloudformation:DeleteChangeSet",
        "cloudformation:DescribeChangeSet",
        "cloudformation:DescribeStacks",
        "cloudformation:ExecuteChangeSet",
        "cloudformation:CreateStack",
        "cloudformation:UpdateStack"
      ],
      "Effect": "Allow",
      "Resource": "*",
      "Sid": "CloudFormationPermissions"
    },
    {
      "Action": [
        "s3:GetObject*",
        "s3:GetBucket*",
        "s3:List*",
        "s3:Abort*",
        "s3:DeleteObject*",
        "s3:PutObject*"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:s3:::cdk-accel-assets-856463869815-eu-central-1",
        "arn:aws:s3:::cdk-accel-assets-856463869815-eu-central-1/*"
      ],
      "Sid": "PipelineCrossAccountArtifactsBucket"
    },
    {
      "Action": "iam:PassRole",
      "Effect": "Allow",
      "Resource": "arn:aws:iam::230760004579:role/cdk-accel-cfn-exec-role-230760004579-eu-central-1",
      "Sid": "CliPermissions"
    },
    {
      "Action": [
        "cloudformation:DescribeStackEvents",
        "cloudformation:GetTemplate",
        "cloudformation:DeleteStack",
        "cloudformation:UpdateTerminationProtection",
        "sts:GetCallerIdentity"
      ],
      "Effect": "Allow",
      "Resource": "*",
      "Sid": "CfnPermissions"
    },
    {
      "Action": [
        "s3:GetObject*",
        "s3:GetBucket*",
        "s3:List*"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:s3:::cdk-accel-assets-856463869815-eu-central-1",
        "arn:aws:s3:::cdk-accel-assets-856463869815-eu-central-1/*"
      ],
      "Sid": "CliStagingBucket"
    },
    {
      "Action": "ssm:GetParameter",
      "Effect": "Allow",
      "Resource": "arn:aws:ssm:eu-central-1:230760004579:parameter/cdk-bootstrap/accel/version",
      "Sid": "ReadVersion"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "cdk-accel-deploy-role-230760004579-eu-central-1"
}

resource "aws_iam_role_policy" "tfer--cdk-accel-deploy-role-230760004579-us-east-2_PipelineCrossAccountArtifactsKey6069D325" {
  name = "PipelineCrossAccountArtifactsKey6069D325"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "kms:Decrypt",
        "kms:DescribeKey",
        "kms:Encrypt",
        "kms:ReEncrypt*",
        "kms:GenerateDataKey*"
      ],
      "Condition": {
        "StringEquals": {
          "kms:ViaService": "s3.us-east-2.amazonaws.com"
        }
      },
      "Effect": "Allow",
      "Resource": [
        "arn:aws:kms:*:856463869815:*"
      ],
      "Sid": "PipelineCrossAccountArtifactsKey"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "cdk-accel-deploy-role-230760004579-us-east-2"
}

resource "aws_iam_role_policy" "tfer--cdk-accel-deploy-role-230760004579-us-east-2_default" {
  name = "default"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "cloudformation:CreateChangeSet",
        "cloudformation:DeleteChangeSet",
        "cloudformation:DescribeChangeSet",
        "cloudformation:DescribeStacks",
        "cloudformation:ExecuteChangeSet",
        "cloudformation:CreateStack",
        "cloudformation:UpdateStack"
      ],
      "Effect": "Allow",
      "Resource": "*",
      "Sid": "CloudFormationPermissions"
    },
    {
      "Action": [
        "s3:GetObject*",
        "s3:GetBucket*",
        "s3:List*",
        "s3:Abort*",
        "s3:DeleteObject*",
        "s3:PutObject*"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:s3:::cdk-accel-assets-856463869815-us-east-2",
        "arn:aws:s3:::cdk-accel-assets-856463869815-us-east-2/*"
      ],
      "Sid": "PipelineCrossAccountArtifactsBucket"
    },
    {
      "Action": "iam:PassRole",
      "Effect": "Allow",
      "Resource": "arn:aws:iam::230760004579:role/cdk-accel-cfn-exec-role-230760004579-us-east-2",
      "Sid": "CliPermissions"
    },
    {
      "Action": [
        "cloudformation:DescribeStackEvents",
        "cloudformation:GetTemplate",
        "cloudformation:DeleteStack",
        "cloudformation:UpdateTerminationProtection",
        "sts:GetCallerIdentity"
      ],
      "Effect": "Allow",
      "Resource": "*",
      "Sid": "CfnPermissions"
    },
    {
      "Action": [
        "s3:GetObject*",
        "s3:GetBucket*",
        "s3:List*"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:s3:::cdk-accel-assets-856463869815-us-east-2",
        "arn:aws:s3:::cdk-accel-assets-856463869815-us-east-2/*"
      ],
      "Sid": "CliStagingBucket"
    },
    {
      "Action": "ssm:GetParameter",
      "Effect": "Allow",
      "Resource": "arn:aws:ssm:us-east-2:230760004579:parameter/cdk-bootstrap/accel/version",
      "Sid": "ReadVersion"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "cdk-accel-deploy-role-230760004579-us-east-2"
}

resource "aws_iam_role_policy" "tfer--cdk-accel-file-publishing-role-230760004579-ap-northeast-1_cdk-accel-file-publishing-role-default-policy-230760004579-ap-northeast-1" {
  name = "cdk-accel-file-publishing-role-default-policy-230760004579-ap-northeast-1"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "s3:GetObject*",
        "s3:GetBucket*",
        "s3:GetEncryptionConfiguration",
        "s3:List*",
        "s3:DeleteObject*",
        "s3:PutObject*",
        "s3:Abort*"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:s3:::cdk-accel-assets-856463869815-ap-northeast-1",
        "arn:aws:s3:::cdk-accel-assets-856463869815-ap-northeast-1/*"
      ]
    },
    {
      "Action": [
        "kms:Decrypt",
        "kms:DescribeKey",
        "kms:Encrypt",
        "kms:ReEncrypt*",
        "kms:GenerateDataKey*"
      ],
      "Effect": "Allow",
      "Resource": "*"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "cdk-accel-file-publishing-role-230760004579-ap-northeast-1"
}

resource "aws_iam_role_policy" "tfer--cdk-accel-file-publishing-role-230760004579-ap-south-1_cdk-accel-file-publishing-role-default-policy-230760004579-ap-south-1" {
  name = "cdk-accel-file-publishing-role-default-policy-230760004579-ap-south-1"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "s3:GetObject*",
        "s3:GetBucket*",
        "s3:GetEncryptionConfiguration",
        "s3:List*",
        "s3:DeleteObject*",
        "s3:PutObject*",
        "s3:Abort*"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:s3:::cdk-accel-assets-856463869815-ap-south-1",
        "arn:aws:s3:::cdk-accel-assets-856463869815-ap-south-1/*"
      ]
    },
    {
      "Action": [
        "kms:Decrypt",
        "kms:DescribeKey",
        "kms:Encrypt",
        "kms:ReEncrypt*",
        "kms:GenerateDataKey*"
      ],
      "Effect": "Allow",
      "Resource": "*"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "cdk-accel-file-publishing-role-230760004579-ap-south-1"
}

resource "aws_iam_role_policy" "tfer--cdk-accel-file-publishing-role-230760004579-ap-southeast-1_cdk-accel-file-publishing-role-default-policy-230760004579-ap-southeast-1" {
  name = "cdk-accel-file-publishing-role-default-policy-230760004579-ap-southeast-1"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "s3:GetObject*",
        "s3:GetBucket*",
        "s3:GetEncryptionConfiguration",
        "s3:List*",
        "s3:DeleteObject*",
        "s3:PutObject*",
        "s3:Abort*"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:s3:::cdk-accel-assets-856463869815-ap-southeast-1",
        "arn:aws:s3:::cdk-accel-assets-856463869815-ap-southeast-1/*"
      ]
    },
    {
      "Action": [
        "kms:Decrypt",
        "kms:DescribeKey",
        "kms:Encrypt",
        "kms:ReEncrypt*",
        "kms:GenerateDataKey*"
      ],
      "Effect": "Allow",
      "Resource": "*"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "cdk-accel-file-publishing-role-230760004579-ap-southeast-1"
}

resource "aws_iam_role_policy" "tfer--cdk-accel-file-publishing-role-230760004579-ap-southeast-2_cdk-accel-file-publishing-role-default-policy-230760004579-ap-southeast-2" {
  name = "cdk-accel-file-publishing-role-default-policy-230760004579-ap-southeast-2"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "s3:GetObject*",
        "s3:GetBucket*",
        "s3:GetEncryptionConfiguration",
        "s3:List*",
        "s3:DeleteObject*",
        "s3:PutObject*",
        "s3:Abort*"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:s3:::cdk-accel-assets-856463869815-ap-southeast-2",
        "arn:aws:s3:::cdk-accel-assets-856463869815-ap-southeast-2/*"
      ]
    },
    {
      "Action": [
        "kms:Decrypt",
        "kms:DescribeKey",
        "kms:Encrypt",
        "kms:ReEncrypt*",
        "kms:GenerateDataKey*"
      ],
      "Effect": "Allow",
      "Resource": "*"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "cdk-accel-file-publishing-role-230760004579-ap-southeast-2"
}

resource "aws_iam_role_policy" "tfer--cdk-accel-file-publishing-role-230760004579-ap-southeast-3_cdk-accel-file-publishing-role-default-policy-230760004579-ap-southeast-3" {
  name = "cdk-accel-file-publishing-role-default-policy-230760004579-ap-southeast-3"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "s3:GetObject*",
        "s3:GetBucket*",
        "s3:GetEncryptionConfiguration",
        "s3:List*",
        "s3:DeleteObject*",
        "s3:PutObject*",
        "s3:Abort*"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:s3:::cdk-accel-assets-856463869815-ap-southeast-3",
        "arn:aws:s3:::cdk-accel-assets-856463869815-ap-southeast-3/*"
      ]
    },
    {
      "Action": [
        "kms:Decrypt",
        "kms:DescribeKey",
        "kms:Encrypt",
        "kms:ReEncrypt*",
        "kms:GenerateDataKey*"
      ],
      "Effect": "Allow",
      "Resource": "*"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "cdk-accel-file-publishing-role-230760004579-ap-southeast-3"
}

resource "aws_iam_role_policy" "tfer--cdk-accel-file-publishing-role-230760004579-eu-central-1_cdk-accel-file-publishing-role-default-policy-230760004579-eu-central-1" {
  name = "cdk-accel-file-publishing-role-default-policy-230760004579-eu-central-1"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "s3:GetObject*",
        "s3:GetBucket*",
        "s3:GetEncryptionConfiguration",
        "s3:List*",
        "s3:DeleteObject*",
        "s3:PutObject*",
        "s3:Abort*"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:s3:::cdk-accel-assets-856463869815-eu-central-1",
        "arn:aws:s3:::cdk-accel-assets-856463869815-eu-central-1/*"
      ]
    },
    {
      "Action": [
        "kms:Decrypt",
        "kms:DescribeKey",
        "kms:Encrypt",
        "kms:ReEncrypt*",
        "kms:GenerateDataKey*"
      ],
      "Effect": "Allow",
      "Resource": "*"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "cdk-accel-file-publishing-role-230760004579-eu-central-1"
}

resource "aws_iam_role_policy" "tfer--cdk-accel-file-publishing-role-230760004579-us-east-2_cdk-accel-file-publishing-role-default-policy-230760004579-us-east-2" {
  name = "cdk-accel-file-publishing-role-default-policy-230760004579-us-east-2"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "s3:GetObject*",
        "s3:GetBucket*",
        "s3:GetEncryptionConfiguration",
        "s3:List*",
        "s3:DeleteObject*",
        "s3:PutObject*",
        "s3:Abort*"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:s3:::cdk-accel-assets-856463869815-us-east-2",
        "arn:aws:s3:::cdk-accel-assets-856463869815-us-east-2/*"
      ]
    },
    {
      "Action": [
        "kms:Decrypt",
        "kms:DescribeKey",
        "kms:Encrypt",
        "kms:ReEncrypt*",
        "kms:GenerateDataKey*"
      ],
      "Effect": "Allow",
      "Resource": "*"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "cdk-accel-file-publishing-role-230760004579-us-east-2"
}

resource "aws_iam_role_policy" "tfer--cdk-accel-image-publishing-role-230760004579-ap-northeast-1_cdk-accel-image-publishing-role-default-policy-230760004579-ap-northeast-1" {
  name = "cdk-accel-image-publishing-role-default-policy-230760004579-ap-northeast-1"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "ecr:PutImage",
        "ecr:InitiateLayerUpload",
        "ecr:UploadLayerPart",
        "ecr:CompleteLayerUpload",
        "ecr:BatchCheckLayerAvailability",
        "ecr:DescribeRepositories",
        "ecr:DescribeImages",
        "ecr:BatchGetImage",
        "ecr:GetDownloadUrlForLayer"
      ],
      "Effect": "Allow",
      "Resource": "arn:aws:ecr:ap-northeast-1:230760004579:repository/cdk-accel-container-assets-230760004579-ap-northeast-1"
    },
    {
      "Action": "ecr:GetAuthorizationToken",
      "Effect": "Allow",
      "Resource": "*"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "cdk-accel-image-publishing-role-230760004579-ap-northeast-1"
}

resource "aws_iam_role_policy" "tfer--cdk-accel-image-publishing-role-230760004579-ap-south-1_cdk-accel-image-publishing-role-default-policy-230760004579-ap-south-1" {
  name = "cdk-accel-image-publishing-role-default-policy-230760004579-ap-south-1"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "ecr:PutImage",
        "ecr:InitiateLayerUpload",
        "ecr:UploadLayerPart",
        "ecr:CompleteLayerUpload",
        "ecr:BatchCheckLayerAvailability",
        "ecr:DescribeRepositories",
        "ecr:DescribeImages",
        "ecr:BatchGetImage",
        "ecr:GetDownloadUrlForLayer"
      ],
      "Effect": "Allow",
      "Resource": "arn:aws:ecr:ap-south-1:230760004579:repository/cdk-accel-container-assets-230760004579-ap-south-1"
    },
    {
      "Action": "ecr:GetAuthorizationToken",
      "Effect": "Allow",
      "Resource": "*"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "cdk-accel-image-publishing-role-230760004579-ap-south-1"
}

resource "aws_iam_role_policy" "tfer--cdk-accel-image-publishing-role-230760004579-ap-southeast-1_cdk-accel-image-publishing-role-default-policy-230760004579-ap-southeast-1" {
  name = "cdk-accel-image-publishing-role-default-policy-230760004579-ap-southeast-1"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "ecr:PutImage",
        "ecr:InitiateLayerUpload",
        "ecr:UploadLayerPart",
        "ecr:CompleteLayerUpload",
        "ecr:BatchCheckLayerAvailability",
        "ecr:DescribeRepositories",
        "ecr:DescribeImages",
        "ecr:BatchGetImage",
        "ecr:GetDownloadUrlForLayer"
      ],
      "Effect": "Allow",
      "Resource": "arn:aws:ecr:ap-southeast-1:230760004579:repository/cdk-accel-container-assets-230760004579-ap-southeast-1"
    },
    {
      "Action": "ecr:GetAuthorizationToken",
      "Effect": "Allow",
      "Resource": "*"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "cdk-accel-image-publishing-role-230760004579-ap-southeast-1"
}

resource "aws_iam_role_policy" "tfer--cdk-accel-image-publishing-role-230760004579-ap-southeast-2_cdk-accel-image-publishing-role-default-policy-230760004579-ap-southeast-2" {
  name = "cdk-accel-image-publishing-role-default-policy-230760004579-ap-southeast-2"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "ecr:PutImage",
        "ecr:InitiateLayerUpload",
        "ecr:UploadLayerPart",
        "ecr:CompleteLayerUpload",
        "ecr:BatchCheckLayerAvailability",
        "ecr:DescribeRepositories",
        "ecr:DescribeImages",
        "ecr:BatchGetImage",
        "ecr:GetDownloadUrlForLayer"
      ],
      "Effect": "Allow",
      "Resource": "arn:aws:ecr:ap-southeast-2:230760004579:repository/cdk-accel-container-assets-230760004579-ap-southeast-2"
    },
    {
      "Action": "ecr:GetAuthorizationToken",
      "Effect": "Allow",
      "Resource": "*"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "cdk-accel-image-publishing-role-230760004579-ap-southeast-2"
}

resource "aws_iam_role_policy" "tfer--cdk-accel-image-publishing-role-230760004579-ap-southeast-3_cdk-accel-image-publishing-role-default-policy-230760004579-ap-southeast-3" {
  name = "cdk-accel-image-publishing-role-default-policy-230760004579-ap-southeast-3"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "ecr:PutImage",
        "ecr:InitiateLayerUpload",
        "ecr:UploadLayerPart",
        "ecr:CompleteLayerUpload",
        "ecr:BatchCheckLayerAvailability",
        "ecr:DescribeRepositories",
        "ecr:DescribeImages",
        "ecr:BatchGetImage",
        "ecr:GetDownloadUrlForLayer"
      ],
      "Effect": "Allow",
      "Resource": "arn:aws:ecr:ap-southeast-3:230760004579:repository/cdk-accel-container-assets-230760004579-ap-southeast-3"
    },
    {
      "Action": "ecr:GetAuthorizationToken",
      "Effect": "Allow",
      "Resource": "*"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "cdk-accel-image-publishing-role-230760004579-ap-southeast-3"
}

resource "aws_iam_role_policy" "tfer--cdk-accel-image-publishing-role-230760004579-eu-central-1_cdk-accel-image-publishing-role-default-policy-230760004579-eu-central-1" {
  name = "cdk-accel-image-publishing-role-default-policy-230760004579-eu-central-1"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "ecr:PutImage",
        "ecr:InitiateLayerUpload",
        "ecr:UploadLayerPart",
        "ecr:CompleteLayerUpload",
        "ecr:BatchCheckLayerAvailability",
        "ecr:DescribeRepositories",
        "ecr:DescribeImages",
        "ecr:BatchGetImage",
        "ecr:GetDownloadUrlForLayer"
      ],
      "Effect": "Allow",
      "Resource": "arn:aws:ecr:eu-central-1:230760004579:repository/cdk-accel-container-assets-230760004579-eu-central-1"
    },
    {
      "Action": "ecr:GetAuthorizationToken",
      "Effect": "Allow",
      "Resource": "*"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "cdk-accel-image-publishing-role-230760004579-eu-central-1"
}

resource "aws_iam_role_policy" "tfer--cdk-accel-image-publishing-role-230760004579-us-east-2_cdk-accel-image-publishing-role-default-policy-230760004579-us-east-2" {
  name = "cdk-accel-image-publishing-role-default-policy-230760004579-us-east-2"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "ecr:PutImage",
        "ecr:InitiateLayerUpload",
        "ecr:UploadLayerPart",
        "ecr:CompleteLayerUpload",
        "ecr:BatchCheckLayerAvailability",
        "ecr:DescribeRepositories",
        "ecr:DescribeImages",
        "ecr:BatchGetImage",
        "ecr:GetDownloadUrlForLayer"
      ],
      "Effect": "Allow",
      "Resource": "arn:aws:ecr:us-east-2:230760004579:repository/cdk-accel-container-assets-230760004579-us-east-2"
    },
    {
      "Action": "ecr:GetAuthorizationToken",
      "Effect": "Allow",
      "Resource": "*"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "cdk-accel-image-publishing-role-230760004579-us-east-2"
}

resource "aws_iam_role_policy" "tfer--cdk-accel-lookup-role-230760004579-ap-northeast-1_LookupRolePolicy" {
  name = "LookupRolePolicy"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": "kms:Decrypt",
      "Effect": "Deny",
      "Resource": "*",
      "Sid": "DontReadSecrets"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "cdk-accel-lookup-role-230760004579-ap-northeast-1"
}

resource "aws_iam_role_policy" "tfer--cdk-accel-lookup-role-230760004579-ap-south-1_LookupRolePolicy" {
  name = "LookupRolePolicy"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": "kms:Decrypt",
      "Effect": "Deny",
      "Resource": "*",
      "Sid": "DontReadSecrets"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "cdk-accel-lookup-role-230760004579-ap-south-1"
}

resource "aws_iam_role_policy" "tfer--cdk-accel-lookup-role-230760004579-ap-southeast-1_LookupRolePolicy" {
  name = "LookupRolePolicy"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": "kms:Decrypt",
      "Effect": "Deny",
      "Resource": "*",
      "Sid": "DontReadSecrets"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "cdk-accel-lookup-role-230760004579-ap-southeast-1"
}

resource "aws_iam_role_policy" "tfer--cdk-accel-lookup-role-230760004579-ap-southeast-2_LookupRolePolicy" {
  name = "LookupRolePolicy"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": "kms:Decrypt",
      "Effect": "Deny",
      "Resource": "*",
      "Sid": "DontReadSecrets"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "cdk-accel-lookup-role-230760004579-ap-southeast-2"
}

resource "aws_iam_role_policy" "tfer--cdk-accel-lookup-role-230760004579-ap-southeast-3_LookupRolePolicy" {
  name = "LookupRolePolicy"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": "kms:Decrypt",
      "Effect": "Deny",
      "Resource": "*",
      "Sid": "DontReadSecrets"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "cdk-accel-lookup-role-230760004579-ap-southeast-3"
}

resource "aws_iam_role_policy" "tfer--cdk-accel-lookup-role-230760004579-eu-central-1_LookupRolePolicy" {
  name = "LookupRolePolicy"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": "kms:Decrypt",
      "Effect": "Deny",
      "Resource": "*",
      "Sid": "DontReadSecrets"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "cdk-accel-lookup-role-230760004579-eu-central-1"
}

resource "aws_iam_role_policy" "tfer--cdk-accel-lookup-role-230760004579-us-east-2_LookupRolePolicy" {
  name = "LookupRolePolicy"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": "kms:Decrypt",
      "Effect": "Deny",
      "Resource": "*",
      "Sid": "DontReadSecrets"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "cdk-accel-lookup-role-230760004579-us-east-2"
}

resource "aws_iam_role_policy" "tfer--codebuild-sid_backend_product_uat-service-role_authorization" {
  name = "authorization"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": "ecr:GetAuthorizationToken",
      "Effect": "Allow",
      "Resource": "*",
      "Sid": "Statement1"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "codebuild-sid_backend_product_uat-service-role"
}

resource "aws_iam_role_policy" "tfer--cross-account-code-build-backend-ui_code-build" {
  name = "code-build"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "sts:*"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:iam::575104245288:role/cross-account-role-common-sph-uat"
      ],
      "Sid": "Statement1"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "cross-account-code-build-backend-ui"
}

resource "aws_iam_role_policy" "tfer--crossaccount-codebuild-access_cross-account-codebuild-indo-uat" {
  name = "cross-account-codebuild-indo-uat"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "sts:*"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:iam::575104245288:role/crossaccount-commit-indo-uat"
      ],
      "Sid": "Statement1"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "crossaccount-codebuild-access"
}

resource "aws_iam_role_policy" "tfer--leadgeneration-role-v2nrysz5_ec2-vpc" {
  name = "ec2-vpc"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "ec2:CreateNetworkInterface",
        "ec2:DeleteNetworkInterface",
        "ec2:DescribeNetworkInterfaces"
      ],
      "Effect": "Allow",
      "Resource": "*",
      "Sid": "VisualEditor0"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "leadgeneration-role-v2nrysz5"
}

resource "aws_iam_role_policy" "tfer--parallax-lambda-indo-LambdaExecutionRole-Q2EV6ZxRXuuw_LambdaLoggingPermissions" {
  name = "LambdaLoggingPermissions"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "logs:CreateLogGroup",
        "logs:CreateLogStream",
        "logs:PutLogEvents"
      ],
      "Effect": "Allow",
      "Resource": "arn:aws:logs:ap-southeast-3:230760004579:log-group:/aws/lambda/cms-parallax-lambda:*"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "parallax-lambda-indo-LambdaExecutionRole-Q2EV6ZxRXuuw"
}

resource "aws_iam_role_policy" "tfer--sd-jakarta-Indonesia-CMS-UAT-vpcflowlogs-role_sd-jakarta-Indonesia-CMS-UAT-vpcflowlogs-policy" {
  name = "sd-jakarta-Indonesia-CMS-UAT-vpcflowlogs-policy"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "logs:CreateLogStream",
        "logs:PutLogEvents",
        "logs:DescribeLogGroups",
        "logs:DescribeLogStreams"
      ],
      "Effect": "Allow",
      "Resource": "arn:aws:logs:ap-southeast-3:230760004579:log-group:sd-jakarta-Indonesia-CMS-UAT-vpcflowlogs-loggroup:*"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "sd-jakarta-Indonesia-CMS-UAT-vpcflowlogs-role"
}

resource "aws_iam_role_policy" "tfer--sid-cms-backend-content-uat_cross-account-policy" {
  name = "cross-account-policy"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "sts:AssumeRole"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:iam::863432164377:role/cross-account-indonesia"
      ],
      "Sid": "Statement1"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "sid-cms-backend-content-uat"
}

resource "aws_iam_role_policy" "tfer--sid-cms-backend-product-uat_cross-account-policy" {
  name = "cross-account-policy"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "sts:AssumeRole"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:iam::863432164377:role/cross-account-indonesia"
      ],
      "Sid": "Statement1"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "sid-cms-backend-product-uat"
}

resource "aws_iam_role_policy" "tfer--sid-cms-frontend-content-uat_cross-account-policy" {
  name = "cross-account-policy"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "sts:AssumeRole"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:iam::863432164377:role/cross-account-indonesia"
      ],
      "Sid": "Statement1"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "sid-cms-frontend-content-uat"
}

resource "aws_iam_role_policy" "tfer--sid-cms-frontend-product-uat_cross-account-policy" {
  name = "cross-account-policy"

  policy = <<POLICY
{
  "Statement": [
    {
      "Action": [
        "sts:AssumeRole"
      ],
      "Effect": "Allow",
      "Resource": [
        "arn:aws:iam::863432164377:role/cross-account-indonesia"
      ],
      "Sid": "Statement1"
    }
  ],
  "Version": "2012-10-17"
}
POLICY

  role = "sid-cms-frontend-product-uat"
}
