resource "aws_iam_instance_profile" "tfer--ecsInstanceRole" {
  name = "ecsInstanceRole"
  path = "/"
  role = "ecsInstanceRole"
}

resource "aws_iam_instance_profile" "tfer--sid-cms-uat-ecs-instance-role" {
  name = "sid-cms-uat-ecs-instance-role"
  path = "/"
  role = "sid-cms-uat-ecs-ec2-role"
}

resource "aws_iam_instance_profile" "tfer--ssm-agent" {
  name = "ssm-agent"
  path = "/"
  role = "ssm-agent"
}
