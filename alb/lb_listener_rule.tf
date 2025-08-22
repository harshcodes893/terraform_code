resource "aws_lb_listener_rule" "tfer--arn-003A-aws-003A-elasticloadbalancing-003A-ap-southeast-3-003A-230760004579-003A-listener-rule-002F-app-002F-common-lb-indo-uat-002F-b9ef228549213d1d-002F-cf1fd1d30b7f55dc-002F-1839a2919f3a221b" {
  action {
    forward {
      stickiness {
        duration = "3600"
        enabled  = "false"
      }

      target_group {
        arn    = "arn:aws:elasticloadbalancing:ap-southeast-3:230760004579:targetgroup/sid-cms-backend-content/fd6622a1f2260e19"
        weight = "1"
      }
    }

    order            = "1"
    target_group_arn = "arn:aws:elasticloadbalancing:ap-southeast-3:230760004579:targetgroup/sid-cms-backend-content/fd6622a1f2260e19"
    type             = "forward"
  }

  condition {
    host_header {
      values = ["backend-content.suzukibusinesscloud-indonesiauat.com"]
    }
  }

  listener_arn = "${data.terraform_remote_state.alb.outputs.aws_lb_listener_tfer--arn-003A-aws-003A-elasticloadbalancing-003A-ap-southeast-3-003A-230760004579-003A-listener-002F-app-002F-common-lb-indo-uat-002F-b9ef228549213d1d-002F-cf1fd1d30b7f55dc_id}"
  priority     = "5"
}

resource "aws_lb_listener_rule" "tfer--arn-003A-aws-003A-elasticloadbalancing-003A-ap-southeast-3-003A-230760004579-003A-listener-rule-002F-app-002F-common-lb-indo-uat-002F-b9ef228549213d1d-002F-cf1fd1d30b7f55dc-002F-33acdd66cb982c15" {
  action {
    forward {
      stickiness {
        duration = "3600"
        enabled  = "false"
      }

      target_group {
        arn    = "arn:aws:elasticloadbalancing:ap-southeast-3:230760004579:targetgroup/sid-cms-frontend-product/6f1ea9450b566286"
        weight = "1"
      }
    }

    order            = "1"
    target_group_arn = "arn:aws:elasticloadbalancing:ap-southeast-3:230760004579:targetgroup/sid-cms-frontend-product/6f1ea9450b566286"
    type             = "forward"
  }

  condition {
    host_header {
      values = ["frontend-product.suzukibusinesscloud-indonesiauat.com"]
    }
  }

  listener_arn = "${data.terraform_remote_state.alb.outputs.aws_lb_listener_tfer--arn-003A-aws-003A-elasticloadbalancing-003A-ap-southeast-3-003A-230760004579-003A-listener-002F-app-002F-common-lb-indo-uat-002F-b9ef228549213d1d-002F-cf1fd1d30b7f55dc_id}"
  priority     = "4"
}

resource "aws_lb_listener_rule" "tfer--arn-003A-aws-003A-elasticloadbalancing-003A-ap-southeast-3-003A-230760004579-003A-listener-rule-002F-app-002F-common-lb-indo-uat-002F-b9ef228549213d1d-002F-cf1fd1d30b7f55dc-002F-800ac6868a50d4d5" {
  action {
    forward {
      stickiness {
        duration = "3600"
        enabled  = "false"
      }

      target_group {
        arn    = "arn:aws:elasticloadbalancing:ap-southeast-3:230760004579:targetgroup/sid-cms-backend-ui/25978b497149ba14"
        weight = "1"
      }
    }

    order            = "1"
    target_group_arn = "arn:aws:elasticloadbalancing:ap-southeast-3:230760004579:targetgroup/sid-cms-backend-ui/25978b497149ba14"
    type             = "forward"
  }

  condition {
    host_header {
      values = ["cms.suzukibusinesscloud-indonesiauat.com"]
    }
  }

  listener_arn = "${data.terraform_remote_state.alb.outputs.aws_lb_listener_tfer--arn-003A-aws-003A-elasticloadbalancing-003A-ap-southeast-3-003A-230760004579-003A-listener-002F-app-002F-common-lb-indo-uat-002F-b9ef228549213d1d-002F-cf1fd1d30b7f55dc_id}"
  priority     = "7"
}

resource "aws_lb_listener_rule" "tfer--arn-003A-aws-003A-elasticloadbalancing-003A-ap-southeast-3-003A-230760004579-003A-listener-rule-002F-app-002F-common-lb-indo-uat-002F-b9ef228549213d1d-002F-cf1fd1d30b7f55dc-002F-80576a292d0a08b8" {
  action {
    forward {
      stickiness {
        duration = "3600"
        enabled  = "false"
      }

      target_group {
        arn    = "arn:aws:elasticloadbalancing:ap-southeast-3:230760004579:targetgroup/sid-cms-frontend-content/ab03741123e28eff"
        weight = "1"
      }
    }

    order            = "1"
    target_group_arn = "arn:aws:elasticloadbalancing:ap-southeast-3:230760004579:targetgroup/sid-cms-frontend-content/ab03741123e28eff"
    type             = "forward"
  }

  condition {
    host_header {
      values = ["frontend-content.suzukibusinesscloud-indonesiauat.com"]
    }
  }

  listener_arn = "${data.terraform_remote_state.alb.outputs.aws_lb_listener_tfer--arn-003A-aws-003A-elasticloadbalancing-003A-ap-southeast-3-003A-230760004579-003A-listener-002F-app-002F-common-lb-indo-uat-002F-b9ef228549213d1d-002F-cf1fd1d30b7f55dc_id}"
  priority     = "3"
}

resource "aws_lb_listener_rule" "tfer--arn-003A-aws-003A-elasticloadbalancing-003A-ap-southeast-3-003A-230760004579-003A-listener-rule-002F-app-002F-common-lb-indo-uat-002F-b9ef228549213d1d-002F-cf1fd1d30b7f55dc-002F-9a9d18719210c103" {
  action {
    forward {
      stickiness {
        duration = "3600"
        enabled  = "false"
      }

      target_group {
        arn    = "arn:aws:elasticloadbalancing:ap-southeast-3:230760004579:targetgroup/sid-cms-frontend-ui/fd9f10d91bf85ca7"
        weight = "1"
      }
    }

    order            = "1"
    target_group_arn = "arn:aws:elasticloadbalancing:ap-southeast-3:230760004579:targetgroup/sid-cms-frontend-ui/fd9f10d91bf85ca7"
    type             = "forward"
  }

  condition {
    host_header {
      values = ["website.suzukibusinesscloud-indonesiauat.com"]
    }
  }

  listener_arn = "${data.terraform_remote_state.alb.outputs.aws_lb_listener_tfer--arn-003A-aws-003A-elasticloadbalancing-003A-ap-southeast-3-003A-230760004579-003A-listener-002F-app-002F-common-lb-indo-uat-002F-b9ef228549213d1d-002F-cf1fd1d30b7f55dc_id}"
  priority     = "2"
}

resource "aws_lb_listener_rule" "tfer--arn-003A-aws-003A-elasticloadbalancing-003A-ap-southeast-3-003A-230760004579-003A-listener-rule-002F-app-002F-common-lb-indo-uat-002F-b9ef228549213d1d-002F-cf1fd1d30b7f55dc-002F-b4d3479a68b395b6" {
  action {
    forward {
      stickiness {
        duration = "3600"
        enabled  = "false"
      }

      target_group {
        arn    = "arn:aws:elasticloadbalancing:ap-southeast-3:230760004579:targetgroup/sid-cms-backend-product/71ca58c176850a91"
        weight = "1"
      }
    }

    order            = "1"
    target_group_arn = "arn:aws:elasticloadbalancing:ap-southeast-3:230760004579:targetgroup/sid-cms-backend-product/71ca58c176850a91"
    type             = "forward"
  }

  condition {
    host_header {
      values = ["backend-product.suzukibusinesscloud-indonesiauat.com"]
    }
  }

  listener_arn = "${data.terraform_remote_state.alb.outputs.aws_lb_listener_tfer--arn-003A-aws-003A-elasticloadbalancing-003A-ap-southeast-3-003A-230760004579-003A-listener-002F-app-002F-common-lb-indo-uat-002F-b9ef228549213d1d-002F-cf1fd1d30b7f55dc_id}"
  priority     = "6"
}

resource "aws_lb_listener_rule" "tfer--arn-003A-aws-003A-elasticloadbalancing-003A-ap-southeast-3-003A-230760004579-003A-listener-rule-002F-app-002F-common-lb-indo-uat-002F-b9ef228549213d1d-002F-ff02f49bf2e0af4b-002F-17534a3d9e12516e" {
  action {
    forward {
      stickiness {
        duration = "3600"
        enabled  = "false"
      }

      target_group {
        arn    = "arn:aws:elasticloadbalancing:ap-southeast-3:230760004579:targetgroup/sid-cms-frontend-product/6f1ea9450b566286"
        weight = "1"
      }
    }

    order            = "1"
    target_group_arn = "arn:aws:elasticloadbalancing:ap-southeast-3:230760004579:targetgroup/sid-cms-frontend-product/6f1ea9450b566286"
    type             = "forward"
  }

  condition {
    host_header {
      values = ["frontend-product.suzukibusinesscloud-indonesiauat.com"]
    }
  }

  listener_arn = "${data.terraform_remote_state.alb.outputs.aws_lb_listener_tfer--arn-003A-aws-003A-elasticloadbalancing-003A-ap-southeast-3-003A-230760004579-003A-listener-002F-app-002F-common-lb-indo-uat-002F-b9ef228549213d1d-002F-ff02f49bf2e0af4b_id}"
  priority     = "4"
}

resource "aws_lb_listener_rule" "tfer--arn-003A-aws-003A-elasticloadbalancing-003A-ap-southeast-3-003A-230760004579-003A-listener-rule-002F-app-002F-common-lb-indo-uat-002F-b9ef228549213d1d-002F-ff02f49bf2e0af4b-002F-2aa05e465bfe9766" {
  action {
    forward {
      stickiness {
        duration = "3600"
        enabled  = "false"
      }

      target_group {
        arn    = "arn:aws:elasticloadbalancing:ap-southeast-3:230760004579:targetgroup/sid-cms-frontend-ui/fd9f10d91bf85ca7"
        weight = "1"
      }
    }

    order            = "1"
    target_group_arn = "arn:aws:elasticloadbalancing:ap-southeast-3:230760004579:targetgroup/sid-cms-frontend-ui/fd9f10d91bf85ca7"
    type             = "forward"
  }

  condition {
    host_header {
      values = ["website.suzukibusinesscloud-indonesiauat.com"]
    }
  }

  listener_arn = "${data.terraform_remote_state.alb.outputs.aws_lb_listener_tfer--arn-003A-aws-003A-elasticloadbalancing-003A-ap-southeast-3-003A-230760004579-003A-listener-002F-app-002F-common-lb-indo-uat-002F-b9ef228549213d1d-002F-ff02f49bf2e0af4b_id}"
  priority     = "2"
}

resource "aws_lb_listener_rule" "tfer--arn-003A-aws-003A-elasticloadbalancing-003A-ap-southeast-3-003A-230760004579-003A-listener-rule-002F-app-002F-common-lb-indo-uat-002F-b9ef228549213d1d-002F-ff02f49bf2e0af4b-002F-39e60be9d11ce72e" {
  action {
    forward {
      stickiness {
        duration = "3600"
        enabled  = "false"
      }

      target_group {
        arn    = "arn:aws:elasticloadbalancing:ap-southeast-3:230760004579:targetgroup/sid-cms-frontend-content/ab03741123e28eff"
        weight = "1"
      }
    }

    order            = "1"
    target_group_arn = "arn:aws:elasticloadbalancing:ap-southeast-3:230760004579:targetgroup/sid-cms-frontend-content/ab03741123e28eff"
    type             = "forward"
  }

  condition {
    host_header {
      values = ["frontend-content.suzukibusinesscloud-indonesiauat.com"]
    }
  }

  listener_arn = "${data.terraform_remote_state.alb.outputs.aws_lb_listener_tfer--arn-003A-aws-003A-elasticloadbalancing-003A-ap-southeast-3-003A-230760004579-003A-listener-002F-app-002F-common-lb-indo-uat-002F-b9ef228549213d1d-002F-ff02f49bf2e0af4b_id}"
  priority     = "3"
}

resource "aws_lb_listener_rule" "tfer--arn-003A-aws-003A-elasticloadbalancing-003A-ap-southeast-3-003A-230760004579-003A-listener-rule-002F-app-002F-common-lb-indo-uat-002F-b9ef228549213d1d-002F-ff02f49bf2e0af4b-002F-5bfb09bb34661cdc" {
  action {
    forward {
      stickiness {
        duration = "3600"
        enabled  = "false"
      }

      target_group {
        arn    = "arn:aws:elasticloadbalancing:ap-southeast-3:230760004579:targetgroup/sid-cms-backend-content/fd6622a1f2260e19"
        weight = "1"
      }
    }

    order            = "1"
    target_group_arn = "arn:aws:elasticloadbalancing:ap-southeast-3:230760004579:targetgroup/sid-cms-backend-content/fd6622a1f2260e19"
    type             = "forward"
  }

  condition {
    host_header {
      values = ["backend-content.suzukibusinesscloud-indonesiauat.com"]
    }
  }

  listener_arn = "${data.terraform_remote_state.alb.outputs.aws_lb_listener_tfer--arn-003A-aws-003A-elasticloadbalancing-003A-ap-southeast-3-003A-230760004579-003A-listener-002F-app-002F-common-lb-indo-uat-002F-b9ef228549213d1d-002F-ff02f49bf2e0af4b_id}"
  priority     = "5"
}

resource "aws_lb_listener_rule" "tfer--arn-003A-aws-003A-elasticloadbalancing-003A-ap-southeast-3-003A-230760004579-003A-listener-rule-002F-app-002F-common-lb-indo-uat-002F-b9ef228549213d1d-002F-ff02f49bf2e0af4b-002F-87e79c4fc4a6a20b" {
  action {
    forward {
      stickiness {
        duration = "3600"
        enabled  = "false"
      }

      target_group {
        arn    = "arn:aws:elasticloadbalancing:ap-southeast-3:230760004579:targetgroup/sid-cms-backend-ui/25978b497149ba14"
        weight = "1"
      }
    }

    order            = "1"
    target_group_arn = "arn:aws:elasticloadbalancing:ap-southeast-3:230760004579:targetgroup/sid-cms-backend-ui/25978b497149ba14"
    type             = "forward"
  }

  condition {
    host_header {
      values = ["cms.suzukibusinesscloud-indonesiauat.com"]
    }
  }

  listener_arn = "${data.terraform_remote_state.alb.outputs.aws_lb_listener_tfer--arn-003A-aws-003A-elasticloadbalancing-003A-ap-southeast-3-003A-230760004579-003A-listener-002F-app-002F-common-lb-indo-uat-002F-b9ef228549213d1d-002F-ff02f49bf2e0af4b_id}"
  priority     = "7"
}

resource "aws_lb_listener_rule" "tfer--arn-003A-aws-003A-elasticloadbalancing-003A-ap-southeast-3-003A-230760004579-003A-listener-rule-002F-app-002F-common-lb-indo-uat-002F-b9ef228549213d1d-002F-ff02f49bf2e0af4b-002F-b781f0bf45493bca" {
  action {
    forward {
      stickiness {
        duration = "3600"
        enabled  = "false"
      }

      target_group {
        arn    = "arn:aws:elasticloadbalancing:ap-southeast-3:230760004579:targetgroup/sid-cms-backend-product/71ca58c176850a91"
        weight = "1"
      }
    }

    order            = "1"
    target_group_arn = "arn:aws:elasticloadbalancing:ap-southeast-3:230760004579:targetgroup/sid-cms-backend-product/71ca58c176850a91"
    type             = "forward"
  }

  condition {
    host_header {
      values = ["backend-product.suzukibusinesscloud-indonesiauat.com"]
    }
  }

  listener_arn = "${data.terraform_remote_state.alb.outputs.aws_lb_listener_tfer--arn-003A-aws-003A-elasticloadbalancing-003A-ap-southeast-3-003A-230760004579-003A-listener-002F-app-002F-common-lb-indo-uat-002F-b9ef228549213d1d-002F-ff02f49bf2e0af4b_id}"
  priority     = "6"
}
