data "terraform_remote_state" "identitystore" {
  backend = "local"

  config = {
    path = "../../../../generated/aws/identitystore/ap-southeast-3/terraform.tfstate"
  }
}
