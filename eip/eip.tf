resource "aws_eip" "tfer--eipalloc-0463a14d9bec680f0" {
  domain               = "vpc"
  network_border_group = "ap-southeast-3"
  network_interface    = "eni-006c37ee9d6c8a2c6"
  public_ipv4_pool     = "amazon"

  tags = {
    AWS_Solutions = "CustomControlTowerStackSet"
  }

  tags_all = {
    AWS_Solutions = "CustomControlTowerStackSet"
  }

  vpc = "true"
}

resource "aws_eip" "tfer--eipalloc-0c9a447ede16adc14" {
  domain               = "vpc"
  network_border_group = "ap-southeast-3"
  network_interface    = "eni-06d2debb5de9d34d2"
  public_ipv4_pool     = "amazon"

  tags = {
    AWS_Solutions = "CustomControlTowerStackSet"
  }

  tags_all = {
    AWS_Solutions = "CustomControlTowerStackSet"
  }

  vpc = "true"
}
