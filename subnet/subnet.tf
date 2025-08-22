resource "aws_subnet" "tfer--subnet-03d66d3b6e8561838" {
  assign_ipv6_address_on_creation                = "false"
  cidr_block                                     = "10.8.34.64/26"
  enable_dns64                                   = "false"
  enable_lni_at_device_index                     = "0"
  enable_resource_name_dns_a_record_on_launch    = "false"
  enable_resource_name_dns_aaaa_record_on_launch = "false"
  ipv6_native                                    = "false"
  map_customer_owned_ip_on_launch                = "false"
  map_public_ip_on_launch                        = "true"
  private_dns_hostname_type_on_launch            = "ip-name"

  tags = {
    AWS_Solutions = "CustomControlTowerStackSet"
    Country       = "Indonesia"
    Environment   = "UAT"
    Name          = "sd-jakarta-Indonesia-CMS-UAT-public-subnet-zoneB"
    Project       = "CMS"
    Service       = "Common Master"
  }

  tags_all = {
    AWS_Solutions = "CustomControlTowerStackSet"
    Country       = "Indonesia"
    Environment   = "UAT"
    Name          = "sd-jakarta-Indonesia-CMS-UAT-public-subnet-zoneB"
    Project       = "CMS"
    Service       = "Common Master"
  }

  vpc_id = "${data.terraform_remote_state.vpc.outputs.aws_vpc_tfer--vpc-0c9994ec4c9c04749_id}"
}

resource "aws_subnet" "tfer--subnet-0599170fa7571a6fa" {
  assign_ipv6_address_on_creation                = "false"
  cidr_block                                     = "10.8.34.0/26"
  enable_dns64                                   = "false"
  enable_lni_at_device_index                     = "0"
  enable_resource_name_dns_a_record_on_launch    = "false"
  enable_resource_name_dns_aaaa_record_on_launch = "false"
  ipv6_native                                    = "false"
  map_customer_owned_ip_on_launch                = "false"
  map_public_ip_on_launch                        = "true"
  private_dns_hostname_type_on_launch            = "ip-name"

  tags = {
    AWS_Solutions = "CustomControlTowerStackSet"
    Country       = "Indonesia"
    Environment   = "UAT"
    Name          = "sd-jakarta-Indonesia-CMS-UAT-public-subnet-zoneA"
    Project       = "CMS"
    Service       = "Common Master"
  }

  tags_all = {
    AWS_Solutions = "CustomControlTowerStackSet"
    Country       = "Indonesia"
    Environment   = "UAT"
    Name          = "sd-jakarta-Indonesia-CMS-UAT-public-subnet-zoneA"
    Project       = "CMS"
    Service       = "Common Master"
  }

  vpc_id = "${data.terraform_remote_state.vpc.outputs.aws_vpc_tfer--vpc-0c9994ec4c9c04749_id}"
}

resource "aws_subnet" "tfer--subnet-0855a5fdbf08d2dfa" {
  assign_ipv6_address_on_creation                = "false"
  cidr_block                                     = "10.8.34.192/26"
  enable_dns64                                   = "false"
  enable_lni_at_device_index                     = "0"
  enable_resource_name_dns_a_record_on_launch    = "false"
  enable_resource_name_dns_aaaa_record_on_launch = "false"
  ipv6_native                                    = "false"
  map_customer_owned_ip_on_launch                = "false"
  map_public_ip_on_launch                        = "false"
  private_dns_hostname_type_on_launch            = "ip-name"

  tags = {
    AWS_Solutions = "CustomControlTowerStackSet"
    Country       = "Indonesia"
    Environment   = "UAT"
    Name          = "sd-jakarta-Indonesia-CMS-UAT-web-subnet-zoneB"
    Project       = "CMS"
    Service       = "Common Master"
  }

  tags_all = {
    AWS_Solutions = "CustomControlTowerStackSet"
    Country       = "Indonesia"
    Environment   = "UAT"
    Name          = "sd-jakarta-Indonesia-CMS-UAT-web-subnet-zoneB"
    Project       = "CMS"
    Service       = "Common Master"
  }

  vpc_id = "${data.terraform_remote_state.vpc.outputs.aws_vpc_tfer--vpc-0c9994ec4c9c04749_id}"
}

resource "aws_subnet" "tfer--subnet-09511696b31bdcc00" {
  assign_ipv6_address_on_creation                = "false"
  cidr_block                                     = "10.8.34.128/26"
  enable_dns64                                   = "false"
  enable_lni_at_device_index                     = "0"
  enable_resource_name_dns_a_record_on_launch    = "false"
  enable_resource_name_dns_aaaa_record_on_launch = "false"
  ipv6_native                                    = "false"
  map_customer_owned_ip_on_launch                = "false"
  map_public_ip_on_launch                        = "false"
  private_dns_hostname_type_on_launch            = "ip-name"

  tags = {
    AWS_Solutions = "CustomControlTowerStackSet"
    Country       = "Indonesia"
    Environment   = "UAT"
    Name          = "sd-jakarta-Indonesia-CMS-UAT-web-subnet-zoneA"
    Project       = "CMS"
    Service       = "Common Master"
  }

  tags_all = {
    AWS_Solutions = "CustomControlTowerStackSet"
    Country       = "Indonesia"
    Environment   = "UAT"
    Name          = "sd-jakarta-Indonesia-CMS-UAT-web-subnet-zoneA"
    Project       = "CMS"
    Service       = "Common Master"
  }

  vpc_id = "${data.terraform_remote_state.vpc.outputs.aws_vpc_tfer--vpc-0c9994ec4c9c04749_id}"
}

resource "aws_subnet" "tfer--subnet-0c1a91c45f395a6d7" {
  assign_ipv6_address_on_creation                = "false"
  cidr_block                                     = "10.8.33.0/24"
  enable_dns64                                   = "false"
  enable_lni_at_device_index                     = "0"
  enable_resource_name_dns_a_record_on_launch    = "false"
  enable_resource_name_dns_aaaa_record_on_launch = "false"
  ipv6_native                                    = "false"
  map_customer_owned_ip_on_launch                = "false"
  map_public_ip_on_launch                        = "false"
  private_dns_hostname_type_on_launch            = "ip-name"

  tags = {
    AWS_Solutions = "CustomControlTowerStackSet"
    Country       = "Indonesia"
    Environment   = "UAT"
    Name          = "sd-jakarta-Indonesia-CMS-UAT-app-subnet-zoneB"
    Project       = "CMS"
    Service       = "Common Master"
  }

  tags_all = {
    AWS_Solutions = "CustomControlTowerStackSet"
    Country       = "Indonesia"
    Environment   = "UAT"
    Name          = "sd-jakarta-Indonesia-CMS-UAT-app-subnet-zoneB"
    Project       = "CMS"
    Service       = "Common Master"
  }

  vpc_id = "${data.terraform_remote_state.vpc.outputs.aws_vpc_tfer--vpc-0c9994ec4c9c04749_id}"
}

resource "aws_subnet" "tfer--subnet-0d6c63cf0d3b5791c" {
  assign_ipv6_address_on_creation                = "false"
  cidr_block                                     = "10.8.35.0/26"
  enable_dns64                                   = "false"
  enable_lni_at_device_index                     = "0"
  enable_resource_name_dns_a_record_on_launch    = "false"
  enable_resource_name_dns_aaaa_record_on_launch = "false"
  ipv6_native                                    = "false"
  map_customer_owned_ip_on_launch                = "false"
  map_public_ip_on_launch                        = "false"
  private_dns_hostname_type_on_launch            = "ip-name"

  tags = {
    AWS_Solutions = "CustomControlTowerStackSet"
    Country       = "Indonesia"
    Environment   = "UAT"
    Name          = "sd-jakarta-Indonesia-CMS-UAT-db-subnet-zoneA"
    Project       = "CMS"
    Service       = "Common Master"
  }

  tags_all = {
    AWS_Solutions = "CustomControlTowerStackSet"
    Country       = "Indonesia"
    Environment   = "UAT"
    Name          = "sd-jakarta-Indonesia-CMS-UAT-db-subnet-zoneA"
    Project       = "CMS"
    Service       = "Common Master"
  }

  vpc_id = "${data.terraform_remote_state.vpc.outputs.aws_vpc_tfer--vpc-0c9994ec4c9c04749_id}"
}

resource "aws_subnet" "tfer--subnet-0f1321ab1347abae4" {
  assign_ipv6_address_on_creation                = "false"
  cidr_block                                     = "10.8.32.0/24"
  enable_dns64                                   = "false"
  enable_lni_at_device_index                     = "0"
  enable_resource_name_dns_a_record_on_launch    = "false"
  enable_resource_name_dns_aaaa_record_on_launch = "false"
  ipv6_native                                    = "false"
  map_customer_owned_ip_on_launch                = "false"
  map_public_ip_on_launch                        = "false"
  private_dns_hostname_type_on_launch            = "ip-name"

  tags = {
    AWS_Solutions = "CustomControlTowerStackSet"
    Country       = "Indonesia"
    Environment   = "UAT"
    Name          = "sd-jakarta-Indonesia-CMS-UAT-app-subnet-zoneA"
    Project       = "CMS"
    Service       = "Common Master"
  }

  tags_all = {
    AWS_Solutions = "CustomControlTowerStackSet"
    Country       = "Indonesia"
    Environment   = "UAT"
    Name          = "sd-jakarta-Indonesia-CMS-UAT-app-subnet-zoneA"
    Project       = "CMS"
    Service       = "Common Master"
  }

  vpc_id = "${data.terraform_remote_state.vpc.outputs.aws_vpc_tfer--vpc-0c9994ec4c9c04749_id}"
}

resource "aws_subnet" "tfer--subnet-0f769f16002cdabd0" {
  assign_ipv6_address_on_creation                = "false"
  cidr_block                                     = "10.8.35.64/26"
  enable_dns64                                   = "false"
  enable_lni_at_device_index                     = "0"
  enable_resource_name_dns_a_record_on_launch    = "false"
  enable_resource_name_dns_aaaa_record_on_launch = "false"
  ipv6_native                                    = "false"
  map_customer_owned_ip_on_launch                = "false"
  map_public_ip_on_launch                        = "false"
  private_dns_hostname_type_on_launch            = "ip-name"

  tags = {
    AWS_Solutions = "CustomControlTowerStackSet"
    Country       = "Indonesia"
    Environment   = "UAT"
    Name          = "sd-jakarta-Indonesia-CMS-UAT-db-subnet-zoneB"
    Project       = "CMS"
    Service       = "Common Master"
  }

  tags_all = {
    AWS_Solutions = "CustomControlTowerStackSet"
    Country       = "Indonesia"
    Environment   = "UAT"
    Name          = "sd-jakarta-Indonesia-CMS-UAT-db-subnet-zoneB"
    Project       = "CMS"
    Service       = "Common Master"
  }

  vpc_id = "${data.terraform_remote_state.vpc.outputs.aws_vpc_tfer--vpc-0c9994ec4c9c04749_id}"
}
