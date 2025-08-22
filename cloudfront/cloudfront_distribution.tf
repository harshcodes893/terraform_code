resource "aws_cloudfront_distribution" "tfer--E2JIOEB9HU4LL1" {
  default_cache_behavior {
    allowed_methods            = ["GET", "HEAD", "OPTIONS"]
    cache_policy_id            = "${aws_cloudfront_cache_policy.tfer--658327ea-f89d-4fab-a63d-7e88639e58f6.id}"
    cached_methods             = ["GET", "HEAD"]
    compress                   = "true"
    default_ttl                = "0"
    max_ttl                    = "0"
    min_ttl                    = "0"
    origin_request_policy_id   = "88a5eaf4-2fd4-4709-b370-b4c650ea3fcf"
    response_headers_policy_id = "60669652-455b-4ae9-85a4-c4c02393f86c"
    smooth_streaming           = "false"
    target_origin_id           = "sid-cms-uat-website-bucket.s3.ap-southeast-3.amazonaws.com"
    viewer_protocol_policy     = "redirect-to-https"
  }

  enabled         = "true"
  http_version    = "http2"
  is_ipv6_enabled = "true"

  origin {
    connection_attempts      = "3"
    connection_timeout       = "10"
    domain_name              = "sid-cms-uat-website-bucket.s3.ap-southeast-3.amazonaws.com"
    origin_access_control_id = "E2U5DUVRNNT7QM"
    origin_id                = "sid-cms-uat-website-bucket.s3.ap-southeast-3.amazonaws.com"
  }

  price_class = "PriceClass_All"

  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }

  retain_on_delete = "false"
  staging          = "false"

  viewer_certificate {
    cloudfront_default_certificate = "true"
    minimum_protocol_version       = "TLSv1"
  }
}

resource "aws_cloudfront_distribution" "tfer--EJ879CMMIC6JT" {
  custom_error_response {
    error_caching_min_ttl = "10"
    error_code            = "403"
    response_code         = "200"
    response_page_path    = "/index.html"
  }

  default_cache_behavior {
    allowed_methods            = ["DELETE", "GET", "HEAD", "OPTIONS", "PATCH", "POST", "PUT"]
    cache_policy_id            = "${aws_cloudfront_cache_policy.tfer--658327ea-f89d-4fab-a63d-7e88639e58f6.id}"
    cached_methods             = ["GET", "HEAD"]
    compress                   = "true"
    default_ttl                = "0"
    max_ttl                    = "0"
    min_ttl                    = "0"
    origin_request_policy_id   = "88a5eaf4-2fd4-4709-b370-b4c650ea3fcf"
    response_headers_policy_id = "60669652-455b-4ae9-85a4-c4c02393f86c"
    smooth_streaming           = "false"
    target_origin_id           = "sid-cms-uat-bucket.s3.ap-southeast-3.amazonaws.com"
    viewer_protocol_policy     = "redirect-to-https"
  }

  default_root_object = "index.html"
  enabled             = "true"
  http_version        = "http2"
  is_ipv6_enabled     = "true"

  origin {
    connection_attempts      = "3"
    connection_timeout       = "10"
    domain_name              = "sid-cms-uat-bucket.s3.ap-southeast-3.amazonaws.com"
    origin_access_control_id = "E39L1LAHGYY49G"
    origin_id                = "sid-cms-uat-bucket.s3.ap-southeast-3.amazonaws.com"
  }

  price_class = "PriceClass_All"

  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }

  retain_on_delete = "false"
  staging          = "false"

  viewer_certificate {
    cloudfront_default_certificate = "true"
    minimum_protocol_version       = "TLSv1"
  }
}

resource "aws_cloudfront_distribution" "tfer--ER8OMB5PEEGPE" {
  aliases = ["website.suzukibusinesscloud-indonesiauat.com"]

  default_cache_behavior {
    allowed_methods            = ["DELETE", "GET", "HEAD", "OPTIONS", "PATCH", "POST", "PUT"]
    cache_policy_id            = "${aws_cloudfront_cache_policy.tfer--0d1cac05-37b5-4a86-b77a-24d3e07e5654.id}"
    cached_methods             = ["GET", "HEAD", "OPTIONS"]
    compress                   = "true"
    default_ttl                = "0"
    max_ttl                    = "0"
    min_ttl                    = "0"
    origin_request_policy_id   = "216adef6-5c7f-47e4-b989-5492eafa07d3"
    response_headers_policy_id = "398a4354-0f2e-4650-afff-bccb3fd5aab8"
    smooth_streaming           = "false"
    target_origin_id           = "sid-cms-frontend-ui-uat-33960834.ap-southeast-3.elb.amazonaws.com"
    viewer_protocol_policy     = "redirect-to-https"
  }

  enabled         = "true"
  http_version    = "http2"
  is_ipv6_enabled = "true"

  origin {
    connection_attempts = "3"
    connection_timeout  = "10"

    custom_origin_config {
      http_port                = "80"
      https_port               = "443"
      origin_keepalive_timeout = "50"
      origin_protocol_policy   = "https-only"
      origin_read_timeout      = "60"
      origin_ssl_protocols     = ["TLSv1.2"]
    }

    domain_name = "common-lb-indo-uat-1658873391.ap-southeast-3.elb.amazonaws.com"
    origin_id   = "sid-cms-frontend-ui-uat-33960834.ap-southeast-3.elb.amazonaws.com"
  }

  price_class = "PriceClass_All"

  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }

  retain_on_delete = "false"
  staging          = "false"

  viewer_certificate {
    acm_certificate_arn            = "arn:aws:acm:us-east-1:230760004579:certificate/8c0aad02-2c7d-484f-9fbb-4994d59fd28d"
    cloudfront_default_certificate = "false"
    minimum_protocol_version       = "TLSv1.2_2021"
    ssl_support_method             = "sni-only"
  }
}
