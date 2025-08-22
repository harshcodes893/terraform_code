resource "aws_lb_listener" "tfer--arn-003A-aws-003A-elasticloadbalancing-003A-ap-southeast-3-003A-230760004579-003A-listener-002F-app-002F-CMS-Indonesia-Jakarta-UAT-ALB-002F-0ff24cf4d59cfce9-002F-ef20b80a603d6fc5" {
  certificate_arn = "arn:aws:acm:ap-southeast-3:230760004579:certificate/854e3317-e904-46b8-b368-112e1a7df786"

  default_action {
    fixed_response {
      content_type = "text/plain"
      status_code  = "503"
    }

    order = "1"
    type  = "fixed-response"
  }

  load_balancer_arn = "${data.terraform_remote_state.alb.outputs.aws_lb_tfer--CMS-Indonesia-Jakarta-UAT-ALB_id}"

  mutual_authentication {
    ignore_client_certificate_expiry = "false"
    mode                             = "off"
  }

  port       = "443"
  protocol   = "HTTPS"
  ssl_policy = "ELBSecurityPolicy-TLS13-1-2-2021-06"
}

resource "aws_lb_listener" "tfer--arn-003A-aws-003A-elasticloadbalancing-003A-ap-southeast-3-003A-230760004579-003A-listener-002F-app-002F-common-lb-indo-uat-002F-b9ef228549213d1d-002F-cf1fd1d30b7f55dc" {
  certificate_arn = "arn:aws:acm:ap-southeast-3:230760004579:certificate/854e3317-e904-46b8-b368-112e1a7df786"

  default_action {
    fixed_response {
      content_type = "text/plain"
      status_code  = "503"
    }

    order = "1"
    type  = "fixed-response"
  }

  load_balancer_arn = "${data.terraform_remote_state.alb.outputs.aws_lb_tfer--common-lb-indo-uat_id}"

  mutual_authentication {
    ignore_client_certificate_expiry = "false"
    mode                             = "off"
  }

  port       = "443"
  protocol   = "HTTPS"
  ssl_policy = "ELBSecurityPolicy-TLS13-1-2-Res-2021-06"
}

resource "aws_lb_listener" "tfer--arn-003A-aws-003A-elasticloadbalancing-003A-ap-southeast-3-003A-230760004579-003A-listener-002F-app-002F-common-lb-indo-uat-002F-b9ef228549213d1d-002F-ff02f49bf2e0af4b" {
  default_action {
    fixed_response {
      content_type = "text/plain"
      status_code  = "503"
    }

    order = "1"
    type  = "fixed-response"
  }

  load_balancer_arn = "${data.terraform_remote_state.alb.outputs.aws_lb_tfer--common-lb-indo-uat_id}"
  port              = "80"
  protocol          = "HTTP"
}

resource "aws_lb_listener" "tfer--arn-003A-aws-003A-elasticloadbalancing-003A-ap-southeast-3-003A-230760004579-003A-listener-002F-app-002F-sid-cms-backend-content-uat-002F-5cbc6b38e9c7f51c-002F-144e4647266657d3" {
  certificate_arn = "arn:aws:acm:ap-southeast-3:230760004579:certificate/854e3317-e904-46b8-b368-112e1a7df786"

  default_action {
    forward {
      stickiness {
        duration = "3600"
        enabled  = "false"
      }

      target_group {
        arn    = "arn:aws:elasticloadbalancing:ap-southeast-3:230760004579:targetgroup/sid-cms-backend-content-uat/30c002e6ad2983f8"
        weight = "1"
      }
    }

    order            = "1"
    target_group_arn = "arn:aws:elasticloadbalancing:ap-southeast-3:230760004579:targetgroup/sid-cms-backend-content-uat/30c002e6ad2983f8"
    type             = "forward"
  }

  load_balancer_arn = "${data.terraform_remote_state.alb.outputs.aws_lb_tfer--sid-cms-backend-content-uat_id}"

  mutual_authentication {
    ignore_client_certificate_expiry = "false"
    mode                             = "off"
  }

  port       = "443"
  protocol   = "HTTPS"
  ssl_policy = "ELBSecurityPolicy-TLS13-1-2-2021-06"
}

resource "aws_lb_listener" "tfer--arn-003A-aws-003A-elasticloadbalancing-003A-ap-southeast-3-003A-230760004579-003A-listener-002F-app-002F-sid-cms-backend-content-uat-002F-5cbc6b38e9c7f51c-002F-1e5158dfbfd9886e" {
  default_action {
    forward {
      stickiness {
        duration = "0"
        enabled  = "false"
      }

      target_group {
        arn    = "arn:aws:elasticloadbalancing:ap-southeast-3:230760004579:targetgroup/sid-cms-backend-content-uat/30c002e6ad2983f8"
        weight = "1"
      }
    }

    order            = "1"
    target_group_arn = "arn:aws:elasticloadbalancing:ap-southeast-3:230760004579:targetgroup/sid-cms-backend-content-uat/30c002e6ad2983f8"
    type             = "forward"
  }

  load_balancer_arn = "${data.terraform_remote_state.alb.outputs.aws_lb_tfer--sid-cms-backend-content-uat_id}"
  port              = "80"
  protocol          = "HTTP"
}

resource "aws_lb_listener" "tfer--arn-003A-aws-003A-elasticloadbalancing-003A-ap-southeast-3-003A-230760004579-003A-listener-002F-app-002F-sid-cms-backend-product-uat-002F-0d7b0f89736e23a0-002F-761317d7f9a2884d" {
  default_action {
    forward {
      stickiness {
        duration = "0"
        enabled  = "false"
      }

      target_group {
        arn    = "arn:aws:elasticloadbalancing:ap-southeast-3:230760004579:targetgroup/sid-cms-backend-product-uat/aa1811c96fe55459"
        weight = "1"
      }
    }

    order            = "1"
    target_group_arn = "arn:aws:elasticloadbalancing:ap-southeast-3:230760004579:targetgroup/sid-cms-backend-product-uat/aa1811c96fe55459"
    type             = "forward"
  }

  load_balancer_arn = "${data.terraform_remote_state.alb.outputs.aws_lb_tfer--sid-cms-backend-product-uat_id}"
  port              = "80"
  protocol          = "HTTP"
}

resource "aws_lb_listener" "tfer--arn-003A-aws-003A-elasticloadbalancing-003A-ap-southeast-3-003A-230760004579-003A-listener-002F-app-002F-sid-cms-backend-product-uat-002F-0d7b0f89736e23a0-002F-c1bbac81adb6562a" {
  certificate_arn = "arn:aws:acm:ap-southeast-3:230760004579:certificate/854e3317-e904-46b8-b368-112e1a7df786"

  default_action {
    forward {
      stickiness {
        duration = "3600"
        enabled  = "false"
      }

      target_group {
        arn    = "arn:aws:elasticloadbalancing:ap-southeast-3:230760004579:targetgroup/sid-cms-backend-product-uat/aa1811c96fe55459"
        weight = "1"
      }
    }

    order            = "1"
    target_group_arn = "arn:aws:elasticloadbalancing:ap-southeast-3:230760004579:targetgroup/sid-cms-backend-product-uat/aa1811c96fe55459"
    type             = "forward"
  }

  load_balancer_arn = "${data.terraform_remote_state.alb.outputs.aws_lb_tfer--sid-cms-backend-product-uat_id}"

  mutual_authentication {
    ignore_client_certificate_expiry = "false"
    mode                             = "off"
  }

  port       = "443"
  protocol   = "HTTPS"
  ssl_policy = "ELBSecurityPolicy-TLS13-1-2-2021-06"
}

resource "aws_lb_listener" "tfer--arn-003A-aws-003A-elasticloadbalancing-003A-ap-southeast-3-003A-230760004579-003A-listener-002F-app-002F-sid-cms-backend-ui-uat-002F-746d0756f0d626d0-002F-5762426038e7545b" {
  certificate_arn = "arn:aws:acm:ap-southeast-3:230760004579:certificate/854e3317-e904-46b8-b368-112e1a7df786"

  default_action {
    forward {
      stickiness {
        duration = "3600"
        enabled  = "false"
      }

      target_group {
        arn    = "arn:aws:elasticloadbalancing:ap-southeast-3:230760004579:targetgroup/sid-cms-backend-ui-uat/b1098ec2a94c1e67"
        weight = "1"
      }
    }

    order            = "1"
    target_group_arn = "arn:aws:elasticloadbalancing:ap-southeast-3:230760004579:targetgroup/sid-cms-backend-ui-uat/b1098ec2a94c1e67"
    type             = "forward"
  }

  load_balancer_arn = "${data.terraform_remote_state.alb.outputs.aws_lb_tfer--sid-cms-backend-ui-uat_id}"

  mutual_authentication {
    ignore_client_certificate_expiry = "false"
    mode                             = "off"
  }

  port       = "443"
  protocol   = "HTTPS"
  ssl_policy = "ELBSecurityPolicy-TLS13-1-2-2021-06"
}

resource "aws_lb_listener" "tfer--arn-003A-aws-003A-elasticloadbalancing-003A-ap-southeast-3-003A-230760004579-003A-listener-002F-app-002F-sid-cms-backend-ui-uat-002F-746d0756f0d626d0-002F-dfee04ab281ed5a4" {
  default_action {
    forward {
      stickiness {
        duration = "0"
        enabled  = "false"
      }

      target_group {
        arn    = "arn:aws:elasticloadbalancing:ap-southeast-3:230760004579:targetgroup/sid-cms-backend-ui-uat/b1098ec2a94c1e67"
        weight = "1"
      }
    }

    order            = "1"
    target_group_arn = "arn:aws:elasticloadbalancing:ap-southeast-3:230760004579:targetgroup/sid-cms-backend-ui-uat/b1098ec2a94c1e67"
    type             = "forward"
  }

  load_balancer_arn = "${data.terraform_remote_state.alb.outputs.aws_lb_tfer--sid-cms-backend-ui-uat_id}"
  port              = "80"
  protocol          = "HTTP"
}

resource "aws_lb_listener" "tfer--arn-003A-aws-003A-elasticloadbalancing-003A-ap-southeast-3-003A-230760004579-003A-listener-002F-app-002F-sid-cms-frontend-content-uat-002F-a7f82ff8511381de-002F-bdc25fa79444eed7" {
  certificate_arn = "arn:aws:acm:ap-southeast-3:230760004579:certificate/854e3317-e904-46b8-b368-112e1a7df786"

  default_action {
    forward {
      stickiness {
        duration = "3600"
        enabled  = "false"
      }

      target_group {
        arn    = "arn:aws:elasticloadbalancing:ap-southeast-3:230760004579:targetgroup/sid-cms-frontend-content-uat/57485be219dbefcd"
        weight = "1"
      }
    }

    order            = "1"
    target_group_arn = "arn:aws:elasticloadbalancing:ap-southeast-3:230760004579:targetgroup/sid-cms-frontend-content-uat/57485be219dbefcd"
    type             = "forward"
  }

  load_balancer_arn = "${data.terraform_remote_state.alb.outputs.aws_lb_tfer--sid-cms-frontend-content-uat_id}"

  mutual_authentication {
    ignore_client_certificate_expiry = "false"
    mode                             = "off"
  }

  port       = "443"
  protocol   = "HTTPS"
  ssl_policy = "ELBSecurityPolicy-TLS13-1-2-2021-06"
}

resource "aws_lb_listener" "tfer--arn-003A-aws-003A-elasticloadbalancing-003A-ap-southeast-3-003A-230760004579-003A-listener-002F-app-002F-sid-cms-frontend-content-uat-002F-a7f82ff8511381de-002F-f5bfbac15d0c5da3" {
  default_action {
    forward {
      stickiness {
        duration = "0"
        enabled  = "false"
      }

      target_group {
        arn    = "arn:aws:elasticloadbalancing:ap-southeast-3:230760004579:targetgroup/sid-cms-frontend-content-uat/57485be219dbefcd"
        weight = "1"
      }
    }

    order            = "1"
    target_group_arn = "arn:aws:elasticloadbalancing:ap-southeast-3:230760004579:targetgroup/sid-cms-frontend-content-uat/57485be219dbefcd"
    type             = "forward"
  }

  load_balancer_arn = "${data.terraform_remote_state.alb.outputs.aws_lb_tfer--sid-cms-frontend-content-uat_id}"
  port              = "80"
  protocol          = "HTTP"
}

resource "aws_lb_listener" "tfer--arn-003A-aws-003A-elasticloadbalancing-003A-ap-southeast-3-003A-230760004579-003A-listener-002F-app-002F-sid-cms-frontend-product-uat-002F-c4eedcf5b68749ff-002F-554d6a581a6d1061" {
  certificate_arn = "arn:aws:acm:ap-southeast-3:230760004579:certificate/854e3317-e904-46b8-b368-112e1a7df786"

  default_action {
    forward {
      stickiness {
        duration = "3600"
        enabled  = "false"
      }

      target_group {
        arn    = "arn:aws:elasticloadbalancing:ap-southeast-3:230760004579:targetgroup/sid-cms-frontend-product-uat/7ab658d8d244fa6f"
        weight = "1"
      }
    }

    order            = "1"
    target_group_arn = "arn:aws:elasticloadbalancing:ap-southeast-3:230760004579:targetgroup/sid-cms-frontend-product-uat/7ab658d8d244fa6f"
    type             = "forward"
  }

  load_balancer_arn = "${data.terraform_remote_state.alb.outputs.aws_lb_tfer--sid-cms-frontend-product-uat_id}"

  mutual_authentication {
    ignore_client_certificate_expiry = "false"
    mode                             = "off"
  }

  port       = "443"
  protocol   = "HTTPS"
  ssl_policy = "ELBSecurityPolicy-TLS13-1-2-2021-06"
}

resource "aws_lb_listener" "tfer--arn-003A-aws-003A-elasticloadbalancing-003A-ap-southeast-3-003A-230760004579-003A-listener-002F-app-002F-sid-cms-frontend-product-uat-002F-c4eedcf5b68749ff-002F-f78063eb25e473e1" {
  default_action {
    forward {
      stickiness {
        duration = "0"
        enabled  = "false"
      }

      target_group {
        arn    = "arn:aws:elasticloadbalancing:ap-southeast-3:230760004579:targetgroup/sid-cms-frontend-product-uat/7ab658d8d244fa6f"
        weight = "1"
      }
    }

    order            = "1"
    target_group_arn = "arn:aws:elasticloadbalancing:ap-southeast-3:230760004579:targetgroup/sid-cms-frontend-product-uat/7ab658d8d244fa6f"
    type             = "forward"
  }

  load_balancer_arn = "${data.terraform_remote_state.alb.outputs.aws_lb_tfer--sid-cms-frontend-product-uat_id}"
  port              = "80"
  protocol          = "HTTP"
}

resource "aws_lb_listener" "tfer--arn-003A-aws-003A-elasticloadbalancing-003A-ap-southeast-3-003A-230760004579-003A-listener-002F-app-002F-sid-cms-frontend-ui-uat-002F-cf3d0ebdebab23f5-002F-b4f9178030a2becf" {
  certificate_arn = "arn:aws:acm:ap-southeast-3:230760004579:certificate/854e3317-e904-46b8-b368-112e1a7df786"

  default_action {
    forward {
      stickiness {
        duration = "3600"
        enabled  = "false"
      }

      target_group {
        arn    = "arn:aws:elasticloadbalancing:ap-southeast-3:230760004579:targetgroup/sid-cms-frontend-ui-uat/0d6737a1fa395dc8"
        weight = "1"
      }
    }

    order            = "1"
    target_group_arn = "arn:aws:elasticloadbalancing:ap-southeast-3:230760004579:targetgroup/sid-cms-frontend-ui-uat/0d6737a1fa395dc8"
    type             = "forward"
  }

  load_balancer_arn = "${data.terraform_remote_state.alb.outputs.aws_lb_tfer--sid-cms-frontend-ui-uat_id}"

  mutual_authentication {
    ignore_client_certificate_expiry = "false"
    mode                             = "off"
  }

  port       = "443"
  protocol   = "HTTPS"
  ssl_policy = "ELBSecurityPolicy-TLS13-1-2-2021-06"
}

resource "aws_lb_listener" "tfer--arn-003A-aws-003A-elasticloadbalancing-003A-ap-southeast-3-003A-230760004579-003A-listener-002F-app-002F-sid-cms-frontend-ui-uat-002F-cf3d0ebdebab23f5-002F-bb88fc0f033111c8" {
  default_action {
    forward {
      stickiness {
        duration = "0"
        enabled  = "false"
      }

      target_group {
        arn    = "arn:aws:elasticloadbalancing:ap-southeast-3:230760004579:targetgroup/sid-cms-frontend-ui-uat/0d6737a1fa395dc8"
        weight = "1"
      }
    }

    order            = "1"
    target_group_arn = "arn:aws:elasticloadbalancing:ap-southeast-3:230760004579:targetgroup/sid-cms-frontend-ui-uat/0d6737a1fa395dc8"
    type             = "forward"
  }

  load_balancer_arn = "${data.terraform_remote_state.alb.outputs.aws_lb_tfer--sid-cms-frontend-ui-uat_id}"
  port              = "80"
  protocol          = "HTTP"
}
