resource "aws_instance" "tfer--i-08802dc3d57221cd1_ECS-0020-Instance-0020---0020-sid-cms-applications-uat" {
  ami                         = "ami-0e3236bdd6d799163"
  associate_public_ip_address = "false"
  availability_zone           = "ap-southeast-3a"

  capacity_reservation_specification {
    capacity_reservation_preference = "open"
  }

  cpu_core_count = "4"

  cpu_options {
    core_count       = "4"
    threads_per_core = "1"
  }

  cpu_threads_per_core = "1"

  credit_specification {
    cpu_credits = "unlimited"
  }

  disable_api_stop        = "false"
  disable_api_termination = "false"
  ebs_optimized           = "false"

  enclave_options {
    enabled = "false"
  }

  get_password_data                    = "false"
  hibernation                          = "false"
  iam_instance_profile                 = "ecsInstanceRole"
  instance_initiated_shutdown_behavior = "stop"
  instance_type                        = "t4g.xlarge"
  ipv6_address_count                   = "0"
  key_name                             = "sid-indonesia-application-uat"

  launch_template {
    id      = "lt-0429a1a9308344c0c"
    name    = "ECSLaunchTemplate_7IICiqv64Ddy"
    version = "3"
  }

  maintenance_options {
    auto_recovery = "default"
  }

  metadata_options {
    http_endpoint               = "enabled"
    http_protocol_ipv6          = "disabled"
    http_put_response_hop_limit = "1"
    http_tokens                 = "optional"
    instance_metadata_tags      = "disabled"
  }

  monitoring                 = "false"
  placement_partition_number = "0"

  private_dns_name_options {
    enable_resource_name_dns_a_record    = "false"
    enable_resource_name_dns_aaaa_record = "false"
    hostname_type                        = "ip-name"
  }

  private_ip = "10.8.32.23"

  root_block_device {
    delete_on_termination = "true"
    encrypted             = "false"
    volume_size           = "30"
    volume_type           = "gp2"
  }

  source_dest_check = "true"
  subnet_id         = "subnet-0f1321ab1347abae4"

  tags = {
    AmazonECSManaged = ""
    Name             = "ECS Instance - sid-cms-applications-uat"
  }

  tags_all = {
    AmazonECSManaged = ""
    Name             = "ECS Instance - sid-cms-applications-uat"
  }

  tenancy                = "default"
  user_data_base64       = "IyEvYmluL2Jhc2gKICAgIHN1ZG8geXVtIHVwZGF0ZSAteQogICAgc3VkbyB5dW0gaW5zdGFsbCAteSBlY3MtaW5pdAogICAgc3VkbyBzZXJ2aWNlIGRvY2tlciBzdGFydAogICAgc3VkbyBzdGFydCBlY3MKCiAgICAjIEFkZGluZyBjbHVzdGVyIG5hbWUgaW4gZWNzIGNvbmZpZwogICAgZWNobyBFQ1NfQ0xVU1RFUj1zaWQtY21zLWFwcGxpY2F0aW9ucy11YXQgPj4gL2V0Yy9lY3MvZWNzLmNvbmZpZzsKICAgIGNhdCAvZXRjL2Vjcy9lY3MuY29uZmlnIHwgZ3JlcCAiRUNTX0NMVVNURVIiCg=="
  vpc_security_group_ids = ["sg-0724fea44864d7d58"]
}

resource "aws_instance" "tfer--i-0b171e2ffffe36c37_ECS-0020-Instance-0020---0020-sid-cms-applications-uat" {
  ami                         = "ami-0e3236bdd6d799163"
  associate_public_ip_address = "false"
  availability_zone           = "ap-southeast-3b"

  capacity_reservation_specification {
    capacity_reservation_preference = "open"
  }

  cpu_core_count = "4"

  cpu_options {
    core_count       = "4"
    threads_per_core = "1"
  }

  cpu_threads_per_core = "1"

  credit_specification {
    cpu_credits = "unlimited"
  }

  disable_api_stop        = "false"
  disable_api_termination = "false"
  ebs_optimized           = "false"

  enclave_options {
    enabled = "false"
  }

  get_password_data                    = "false"
  hibernation                          = "false"
  iam_instance_profile                 = "ecsInstanceRole"
  instance_initiated_shutdown_behavior = "stop"
  instance_type                        = "t4g.xlarge"
  ipv6_address_count                   = "0"
  key_name                             = "sid-indonesia-application-uat"

  launch_template {
    id      = "lt-0429a1a9308344c0c"
    name    = "ECSLaunchTemplate_7IICiqv64Ddy"
    version = "3"
  }

  maintenance_options {
    auto_recovery = "default"
  }

  metadata_options {
    http_endpoint               = "enabled"
    http_protocol_ipv6          = "disabled"
    http_put_response_hop_limit = "1"
    http_tokens                 = "optional"
    instance_metadata_tags      = "disabled"
  }

  monitoring                 = "false"
  placement_partition_number = "0"

  private_dns_name_options {
    enable_resource_name_dns_a_record    = "false"
    enable_resource_name_dns_aaaa_record = "false"
    hostname_type                        = "ip-name"
  }

  private_ip = "10.8.33.179"

  root_block_device {
    delete_on_termination = "true"
    encrypted             = "false"
    volume_size           = "30"
    volume_type           = "gp2"
  }

  source_dest_check = "true"
  subnet_id         = "subnet-0c1a91c45f395a6d7"

  tags = {
    AmazonECSManaged = ""
    Name             = "ECS Instance - sid-cms-applications-uat"
  }

  tags_all = {
    AmazonECSManaged = ""
    Name             = "ECS Instance - sid-cms-applications-uat"
  }

  tenancy                = "default"
  user_data_base64       = "IyEvYmluL2Jhc2gKICAgIHN1ZG8geXVtIHVwZGF0ZSAteQogICAgc3VkbyB5dW0gaW5zdGFsbCAteSBlY3MtaW5pdAogICAgc3VkbyBzZXJ2aWNlIGRvY2tlciBzdGFydAogICAgc3VkbyBzdGFydCBlY3MKCiAgICAjIEFkZGluZyBjbHVzdGVyIG5hbWUgaW4gZWNzIGNvbmZpZwogICAgZWNobyBFQ1NfQ0xVU1RFUj1zaWQtY21zLWFwcGxpY2F0aW9ucy11YXQgPj4gL2V0Yy9lY3MvZWNzLmNvbmZpZzsKICAgIGNhdCAvZXRjL2Vjcy9lY3MuY29uZmlnIHwgZ3JlcCAiRUNTX0NMVVNURVIiCg=="
  vpc_security_group_ids = ["sg-0724fea44864d7d58"]
}
