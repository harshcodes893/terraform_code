resource "aws_nat_gateway" "tfer--nat-08df710218118cb1e" {
  allocation_id                      = "eipalloc-0c9a447ede16adc14"
  connectivity_type                  = "public"
  private_ip                         = "10.8.34.79"
  secondary_private_ip_address_count = "0"
  subnet_id                          = "subnet-03d66d3b6e8561838"

  tags = {
    AWS_Solutions = "CustomControlTowerStackSet"
    Country       = "Indonesia"
    Environment   = "UAT"
    Name          = "sd-jakarta-Indonesia-CMS-UAT-natgwB"
    Project       = "CMS"
    Service       = "Common Master"
  }

  tags_all = {
    AWS_Solutions = "CustomControlTowerStackSet"
    Country       = "Indonesia"
    Environment   = "UAT"
    Name          = "sd-jakarta-Indonesia-CMS-UAT-natgwB"
    Project       = "CMS"
    Service       = "Common Master"
  }
}

resource "aws_nat_gateway" "tfer--nat-0d63f9168684f560b" {
  allocation_id                      = "eipalloc-0463a14d9bec680f0"
  connectivity_type                  = "public"
  private_ip                         = "10.8.34.21"
  secondary_private_ip_address_count = "0"
  subnet_id                          = "subnet-0599170fa7571a6fa"

  tags = {
    AWS_Solutions = "CustomControlTowerStackSet"
    Country       = "Indonesia"
    Environment   = "UAT"
    Name          = "sd-jakarta-Indonesia-CMS-UAT-natgwA"
    Project       = "CMS"
    Service       = "Common Master"
  }

  tags_all = {
    AWS_Solutions = "CustomControlTowerStackSet"
    Country       = "Indonesia"
    Environment   = "UAT"
    Name          = "sd-jakarta-Indonesia-CMS-UAT-natgwA"
    Project       = "CMS"
    Service       = "Common Master"
  }
}
