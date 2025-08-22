resource "aws_s3_bucket_policy" "tfer--aws-accelerator-s3-access-logs-230760004579-ap-southeast-1" {
  bucket = "aws-accelerator-s3-access-logs-230760004579-ap-southeast-1"
  policy = "{\"Statement\":[{\"Action\":\"s3:*\",\"Condition\":{\"Bool\":{\"aws:SecureTransport\":\"false\"}},\"Effect\":\"Deny\",\"Principal\":{\"AWS\":\"*\"},\"Resource\":[\"arn:aws:s3:::aws-accelerator-s3-access-logs-230760004579-ap-southeast-1\",\"arn:aws:s3:::aws-accelerator-s3-access-logs-230760004579-ap-southeast-1/*\"],\"Sid\":\"deny-insecure-connections\"},{\"Action\":\"s3:PutObject\",\"Condition\":{\"StringEquals\":{\"aws:SourceAccount\":\"230760004579\"}},\"Effect\":\"Allow\",\"Principal\":{\"Service\":\"logging.s3.amazonaws.com\"},\"Resource\":\"arn:aws:s3:::aws-accelerator-s3-access-logs-230760004579-ap-southeast-1/*\",\"Sid\":\"Allow write access for logging service principal\"}],\"Version\":\"2012-10-17\"}"
}

resource "aws_s3_bucket_policy" "tfer--codepipeline-ap-southeast-1-582510044017" {
  bucket = "codepipeline-ap-southeast-1-582510044017"
  policy = "{\"Id\":\"SSEAndSSLPolicy\",\"Statement\":[{\"Action\":\"s3:PutObject\",\"Condition\":{\"StringNotEquals\":{\"s3:x-amz-server-side-encryption\":\"aws:kms\"}},\"Effect\":\"Deny\",\"Principal\":\"*\",\"Resource\":\"arn:aws:s3:::codepipeline-ap-southeast-1-582510044017/*\",\"Sid\":\"DenyUnEncryptedObjectUploads\"},{\"Action\":\"s3:*\",\"Condition\":{\"Bool\":{\"aws:SecureTransport\":\"false\"}},\"Effect\":\"Deny\",\"Principal\":\"*\",\"Resource\":\"arn:aws:s3:::codepipeline-ap-southeast-1-582510044017/*\",\"Sid\":\"DenyInsecureConnections\"}],\"Version\":\"2012-10-17\"}"
}
