data "terraform_remote_state" "sns" {
  backend = "local"

  config = {
    path = "../../../../generated/aws/sns/ap-southeast-3/terraform.tfstate"
  }
}

data "terraform_remote_state" "sqs" {
  backend = "local"

  config = {
    path = "../../../../generated/aws/sqs/ap-southeast-3/terraform.tfstate"
  }
}
