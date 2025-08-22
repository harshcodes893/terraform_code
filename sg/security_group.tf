resource "aws_security_group" "tfer--default_sg-0fbc2f7c41dbd9253" {
  description = "default VPC security group"

  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = "0"
    protocol    = "-1"
    self        = "false"
    to_port     = "0"
  }

  name   = "default"
  vpc_id = "vpc-0c9994ec4c9c04749"
}

resource "aws_security_group" "tfer--sid-cms-uat-alb-sg_sg-04eee5464f02314f7" {
  description = "Managed by Terraform"

  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = "0"
    protocol    = "-1"
    self        = "false"
    to_port     = "0"
  }

  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = "443"
    protocol    = "tcp"
    self        = "false"
    to_port     = "443"
  }

  ingress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = "80"
    protocol    = "tcp"
    self        = "false"
    to_port     = "80"
  }

  name = "sid-cms-uat-alb-sg"

  tags = {
    Name = "sid-cms-uatalb-sg"
  }

  tags_all = {
    Name = "sid-cms-uatalb-sg"
  }

  vpc_id = "vpc-0c9994ec4c9c04749"
}

resource "aws_security_group" "tfer--sid-cms-uat-bastion-sg-01_sg-08adb64e497b63a58" {
  description = "Managed by Terraform"
  name        = "sid-cms-uat-bastion-sg-01"

  tags = {
    Name = "sid-cms-uat-bastion-sg-01"
  }

  tags_all = {
    Name = "sid-cms-uat-bastion-sg-01"
  }

  vpc_id = "vpc-0c9994ec4c9c04749"
}

resource "aws_security_group" "tfer--sid-cms-uat-cluster-sg_sg-0724fea44864d7d58" {
  description = "Managed by Terraform"

  egress {
    cidr_blocks     = ["0.0.0.0/0"]
    from_port       = "0"
    protocol        = "-1"
    security_groups = ["${data.terraform_remote_state.sg.outputs.aws_security_group_tfer--sid-cms-uat-alb-sg_sg-04eee5464f02314f7_id}"]
    self            = "false"
    to_port         = "0"
  }

  ingress {
    from_port       = "0"
    protocol        = "tcp"
    security_groups = ["${data.terraform_remote_state.sg.outputs.aws_security_group_tfer--sid-cms-uat-alb-sg_sg-04eee5464f02314f7_id}"]
    self            = "false"
    to_port         = "65535"
  }

  name = "sid-cms-uat-cluster-sg"

  tags = {
    Name = "sid-cms-uat-cluster-sg"
  }

  tags_all = {
    Name = "sid-cms-uat-cluster-sg"
  }

  vpc_id = "vpc-0c9994ec4c9c04749"
}

resource "aws_security_group" "tfer--sid-cms-uat-mongo-sg-01_sg-042f3b0c7f4fb6b5a" {
  description = "Managed by Terraform"

  egress {
    cidr_blocks = ["0.0.0.0/0"]
    from_port   = "0"
    protocol    = "-1"
    self        = "false"
    to_port     = "0"
  }

  name = "sid-cms-uat-mongo-sg-01"

  tags = {
    Name = "sid-cms-uat-mongo-sg"
  }

  tags_all = {
    Name = "sid-cms-uat-mongo-sg"
  }

  vpc_id = "vpc-0c9994ec4c9c04749"
}
