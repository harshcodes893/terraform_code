provider "aws" {
  region = "ap-southeast-3"
}

terraform {
	required_providers {
		aws = {
	    version = "~> 5.67.0"
		}
  }
}
