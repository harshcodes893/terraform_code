resource "aws_route_table" "tfer--rtb-027963074fccf1b55" {
  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = "nat-0d63f9168684f560b"
  }

  route {
    cidr_block                = "192.168.248.0/21"
    vpc_peering_connection_id = "pcx-0d609ef1451389606"
  }

  tags = {
    AWS_Solutions = "CustomControlTowerStackSet"
    Country       = "Indonesia"
    Environment   = "UAT"
    Name          = "sd-jakarta-Indonesia-CMS-UAT-private-routetable1"
    Project       = "CMS"
    Service       = "Common Master"
  }

  tags_all = {
    AWS_Solutions = "CustomControlTowerStackSet"
    Country       = "Indonesia"
    Environment   = "UAT"
    Name          = "sd-jakarta-Indonesia-CMS-UAT-private-routetable1"
    Project       = "CMS"
    Service       = "Common Master"
  }

  vpc_id = "${data.terraform_remote_state.vpc.outputs.aws_vpc_tfer--vpc-0c9994ec4c9c04749_id}"
}

resource "aws_route_table" "tfer--rtb-06512af804ea09008" {
  route {
    cidr_block = "0.0.0.0/0"
    gateway_id = "igw-079de774bd4892725"
  }

  route {
    cidr_block                = "192.168.248.0/21"
    vpc_peering_connection_id = "pcx-0d609ef1451389606"
  }

  tags = {
    AWS_Solutions = "CustomControlTowerStackSet"
    Country       = "Indonesia"
    Environment   = "UAT"
    Name          = "sd-jakarta-Indonesia-CMS-UAT-public-routetable"
    Project       = "CMS"
    Service       = "Common Master"
  }

  tags_all = {
    AWS_Solutions = "CustomControlTowerStackSet"
    Country       = "Indonesia"
    Environment   = "UAT"
    Name          = "sd-jakarta-Indonesia-CMS-UAT-public-routetable"
    Project       = "CMS"
    Service       = "Common Master"
  }

  vpc_id = "${data.terraform_remote_state.vpc.outputs.aws_vpc_tfer--vpc-0c9994ec4c9c04749_id}"
}

resource "aws_route_table" "tfer--rtb-081382472ebece81b" {
  route {
    cidr_block     = "0.0.0.0/0"
    nat_gateway_id = "nat-08df710218118cb1e"
  }

  route {
    cidr_block                = "192.168.248.0/21"
    vpc_peering_connection_id = "pcx-0d609ef1451389606"
  }

  tags = {
    AWS_Solutions = "CustomControlTowerStackSet"
    Country       = "Indonesia"
    Environment   = "UAT"
    Name          = "sd-jakarta-Indonesia-CMS-UAT-app-routetable2"
    Project       = "CMS"
    Service       = "Common Master"
  }

  tags_all = {
    AWS_Solutions = "CustomControlTowerStackSet"
    Country       = "Indonesia"
    Environment   = "UAT"
    Name          = "sd-jakarta-Indonesia-CMS-UAT-app-routetable2"
    Project       = "CMS"
    Service       = "Common Master"
  }

  vpc_id = "${data.terraform_remote_state.vpc.outputs.aws_vpc_tfer--vpc-0c9994ec4c9c04749_id}"
}

resource "aws_route_table" "tfer--rtb-0d70cd62a44b0fbdd" {
  vpc_id = "${data.terraform_remote_state.vpc.outputs.aws_vpc_tfer--vpc-0c9994ec4c9c04749_id}"
}
