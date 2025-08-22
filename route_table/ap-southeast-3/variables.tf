data "terraform_remote_state" "route_table" {
  backend = "local"

  config = {
    path = "../../../../generated/aws/route_table/ap-southeast-3/terraform.tfstate"
  }
}

data "terraform_remote_state" "subnet" {
  backend = "local"

  config = {
    path = "../../../../generated/aws/subnet/ap-southeast-3/terraform.tfstate"
  }
}

data "terraform_remote_state" "vpc" {
  backend = "local"

  config = {
    path = "../../../../generated/aws/vpc/ap-southeast-3/terraform.tfstate"
  }
}
