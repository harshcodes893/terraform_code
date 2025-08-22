data "terraform_remote_state" "alb" {
  backend = "local"

  config = {
    path = "../../../../generated/aws/alb/ap-southeast-3/terraform.tfstate"
  }
}

data "terraform_remote_state" "sg" {
  backend = "local"

  config = {
    path = "../../../../generated/aws/sg/ap-southeast-3/terraform.tfstate"
  }
}

data "terraform_remote_state" "subnet" {
  backend = "local"

  config = {
    path = "../../../../generated/aws/subnet/ap-southeast-3/terraform.tfstate"
  }
}
