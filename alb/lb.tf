resource "aws_lb" "tfer--CMS-Indonesia-Jakarta-UAT-ALB" {
  client_keep_alive = "3600"

  connection_logs {
    enabled = "false"
  }

  desync_mitigation_mode                      = "defensive"
  drop_invalid_header_fields                  = "false"
  enable_cross_zone_load_balancing            = "true"
  enable_deletion_protection                  = "false"
  enable_http2                                = "true"
  enable_tls_version_and_cipher_suite_headers = "false"
  enable_waf_fail_open                        = "false"
  enable_xff_client_port                      = "false"
  idle_timeout                                = "60"
  internal                                    = "false"
  ip_address_type                             = "ipv4"
  load_balancer_type                          = "application"
  name                                        = "CMS-Indonesia-Jakarta-UAT-ALB"
  preserve_host_header                        = "false"
  security_groups                             = ["sg-04eee5464f02314f7"]

  subnet_mapping {
    subnet_id = "subnet-03d66d3b6e8561838"
  }

  subnet_mapping {
    subnet_id = "subnet-0599170fa7571a6fa"
  }

  subnets                    = ["subnet-03d66d3b6e8561838", "subnet-0599170fa7571a6fa"]
  xff_header_processing_mode = "append"
}

resource "aws_lb" "tfer--common-lb-indo-uat" {
  client_keep_alive = "3600"

  connection_logs {
    enabled = "false"
  }

  desync_mitigation_mode                      = "defensive"
  drop_invalid_header_fields                  = "false"
  enable_cross_zone_load_balancing            = "true"
  enable_deletion_protection                  = "false"
  enable_http2                                = "true"
  enable_tls_version_and_cipher_suite_headers = "false"
  enable_waf_fail_open                        = "false"
  enable_xff_client_port                      = "false"
  idle_timeout                                = "60"
  internal                                    = "false"
  ip_address_type                             = "ipv4"
  load_balancer_type                          = "application"
  name                                        = "common-lb-indo-uat"
  preserve_host_header                        = "false"
  security_groups                             = ["sg-04eee5464f02314f7"]

  subnet_mapping {
    subnet_id = "subnet-03d66d3b6e8561838"
  }

  subnet_mapping {
    subnet_id = "subnet-0599170fa7571a6fa"
  }

  subnets                    = ["subnet-03d66d3b6e8561838", "subnet-0599170fa7571a6fa"]
  xff_header_processing_mode = "append"
}

resource "aws_lb" "tfer--sid-cms-backend-content-uat" {
  client_keep_alive = "3600"

  connection_logs {
    enabled = "false"
  }

  desync_mitigation_mode                      = "defensive"
  drop_invalid_header_fields                  = "false"
  enable_cross_zone_load_balancing            = "true"
  enable_deletion_protection                  = "false"
  enable_http2                                = "true"
  enable_tls_version_and_cipher_suite_headers = "false"
  enable_waf_fail_open                        = "false"
  enable_xff_client_port                      = "false"
  idle_timeout                                = "60"
  internal                                    = "false"
  ip_address_type                             = "ipv4"
  load_balancer_type                          = "application"
  name                                        = "sid-cms-backend-content-uat"
  preserve_host_header                        = "false"
  security_groups                             = ["sg-04eee5464f02314f7"]

  subnet_mapping {
    subnet_id = "subnet-03d66d3b6e8561838"
  }

  subnet_mapping {
    subnet_id = "subnet-0599170fa7571a6fa"
  }

  subnets                    = ["subnet-03d66d3b6e8561838", "subnet-0599170fa7571a6fa"]
  xff_header_processing_mode = "append"
}

resource "aws_lb" "tfer--sid-cms-backend-product-uat" {
  client_keep_alive = "3600"

  connection_logs {
    enabled = "false"
  }

  desync_mitigation_mode                      = "defensive"
  drop_invalid_header_fields                  = "false"
  enable_cross_zone_load_balancing            = "true"
  enable_deletion_protection                  = "false"
  enable_http2                                = "true"
  enable_tls_version_and_cipher_suite_headers = "false"
  enable_waf_fail_open                        = "false"
  enable_xff_client_port                      = "false"
  idle_timeout                                = "60"
  internal                                    = "false"
  ip_address_type                             = "ipv4"
  load_balancer_type                          = "application"
  name                                        = "sid-cms-backend-product-uat"
  preserve_host_header                        = "false"
  security_groups                             = ["sg-04eee5464f02314f7"]

  subnet_mapping {
    subnet_id = "subnet-03d66d3b6e8561838"
  }

  subnet_mapping {
    subnet_id = "subnet-0599170fa7571a6fa"
  }

  subnets                    = ["subnet-03d66d3b6e8561838", "subnet-0599170fa7571a6fa"]
  xff_header_processing_mode = "append"
}

resource "aws_lb" "tfer--sid-cms-backend-ui-uat" {
  client_keep_alive = "3600"

  connection_logs {
    enabled = "false"
  }

  desync_mitigation_mode                      = "defensive"
  drop_invalid_header_fields                  = "false"
  enable_cross_zone_load_balancing            = "true"
  enable_deletion_protection                  = "false"
  enable_http2                                = "true"
  enable_tls_version_and_cipher_suite_headers = "false"
  enable_waf_fail_open                        = "false"
  enable_xff_client_port                      = "false"
  idle_timeout                                = "60"
  internal                                    = "false"
  ip_address_type                             = "ipv4"
  load_balancer_type                          = "application"
  name                                        = "sid-cms-backend-ui-uat"
  preserve_host_header                        = "false"
  security_groups                             = ["sg-04eee5464f02314f7"]

  subnet_mapping {
    subnet_id = "subnet-03d66d3b6e8561838"
  }

  subnet_mapping {
    subnet_id = "subnet-0599170fa7571a6fa"
  }

  subnets                    = ["subnet-03d66d3b6e8561838", "subnet-0599170fa7571a6fa"]
  xff_header_processing_mode = "append"
}

resource "aws_lb" "tfer--sid-cms-frontend-content-uat" {
  client_keep_alive = "3600"

  connection_logs {
    enabled = "false"
  }

  desync_mitigation_mode                      = "defensive"
  drop_invalid_header_fields                  = "false"
  enable_cross_zone_load_balancing            = "true"
  enable_deletion_protection                  = "false"
  enable_http2                                = "true"
  enable_tls_version_and_cipher_suite_headers = "false"
  enable_waf_fail_open                        = "false"
  enable_xff_client_port                      = "false"
  idle_timeout                                = "60"
  internal                                    = "false"
  ip_address_type                             = "ipv4"
  load_balancer_type                          = "application"
  name                                        = "sid-cms-frontend-content-uat"
  preserve_host_header                        = "false"
  security_groups                             = ["sg-04eee5464f02314f7"]

  subnet_mapping {
    subnet_id = "subnet-03d66d3b6e8561838"
  }

  subnet_mapping {
    subnet_id = "subnet-0599170fa7571a6fa"
  }

  subnets                    = ["subnet-03d66d3b6e8561838", "subnet-0599170fa7571a6fa"]
  xff_header_processing_mode = "append"
}

resource "aws_lb" "tfer--sid-cms-frontend-product-uat" {
  client_keep_alive = "3600"

  connection_logs {
    enabled = "false"
  }

  desync_mitigation_mode                      = "defensive"
  drop_invalid_header_fields                  = "false"
  enable_cross_zone_load_balancing            = "true"
  enable_deletion_protection                  = "false"
  enable_http2                                = "true"
  enable_tls_version_and_cipher_suite_headers = "false"
  enable_waf_fail_open                        = "false"
  enable_xff_client_port                      = "false"
  idle_timeout                                = "60"
  internal                                    = "false"
  ip_address_type                             = "ipv4"
  load_balancer_type                          = "application"
  name                                        = "sid-cms-frontend-product-uat"
  preserve_host_header                        = "false"
  security_groups                             = ["sg-04eee5464f02314f7"]

  subnet_mapping {
    subnet_id = "subnet-03d66d3b6e8561838"
  }

  subnet_mapping {
    subnet_id = "subnet-0599170fa7571a6fa"
  }

  subnets                    = ["subnet-03d66d3b6e8561838", "subnet-0599170fa7571a6fa"]
  xff_header_processing_mode = "append"
}

resource "aws_lb" "tfer--sid-cms-frontend-ui-uat" {
  client_keep_alive = "3600"

  connection_logs {
    enabled = "false"
  }

  desync_mitigation_mode                      = "defensive"
  drop_invalid_header_fields                  = "false"
  enable_cross_zone_load_balancing            = "true"
  enable_deletion_protection                  = "false"
  enable_http2                                = "true"
  enable_tls_version_and_cipher_suite_headers = "false"
  enable_waf_fail_open                        = "false"
  enable_xff_client_port                      = "false"
  idle_timeout                                = "60"
  internal                                    = "false"
  ip_address_type                             = "ipv4"
  load_balancer_type                          = "application"
  name                                        = "sid-cms-frontend-ui-uat"
  preserve_host_header                        = "false"
  security_groups                             = ["sg-04eee5464f02314f7"]

  subnet_mapping {
    subnet_id = "subnet-03d66d3b6e8561838"
  }

  subnet_mapping {
    subnet_id = "subnet-0599170fa7571a6fa"
  }

  subnets                    = ["subnet-03d66d3b6e8561838", "subnet-0599170fa7571a6fa"]
  xff_header_processing_mode = "append"
}
