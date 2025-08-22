provider "aws" {
  region = "ap-south-1"
}

terraform {
	required_providers {
		aws = {
	    version = "~> 5.67.0"
		}
  }
}
