resource "aws_main_route_table_association" "tfer--vpc-0c9994ec4c9c04749" {
  route_table_id = "${data.terraform_remote_state.route_table.outputs.aws_route_table_tfer--rtb-0d70cd62a44b0fbdd_id}"
  vpc_id         = "${data.terraform_remote_state.vpc.outputs.aws_vpc_tfer--vpc-0c9994ec4c9c04749_id}"
}
