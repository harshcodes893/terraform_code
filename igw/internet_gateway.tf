resource "aws_internet_gateway" "tfer--igw-079de774bd4892725" {
  tags = {
    AWS_Solutions = "CustomControlTowerStackSet"
    Name          = "sd-jakarta-Indonesia-CMS-UAT-igw"
  }

  tags_all = {
    AWS_Solutions = "CustomControlTowerStackSet"
    Name          = "sd-jakarta-Indonesia-CMS-UAT-igw"
  }

  vpc_id = "vpc-0c9994ec4c9c04749"
}
