resource "aws_route_table_association" "tfer--subnet-03d66d3b6e8561838" {
  route_table_id = "${data.terraform_remote_state.route_table.outputs.aws_route_table_tfer--rtb-06512af804ea09008_id}"
  subnet_id      = "${data.terraform_remote_state.subnet.outputs.aws_subnet_tfer--subnet-03d66d3b6e8561838_id}"
}

resource "aws_route_table_association" "tfer--subnet-0599170fa7571a6fa" {
  route_table_id = "${data.terraform_remote_state.route_table.outputs.aws_route_table_tfer--rtb-06512af804ea09008_id}"
  subnet_id      = "${data.terraform_remote_state.subnet.outputs.aws_subnet_tfer--subnet-0599170fa7571a6fa_id}"
}

resource "aws_route_table_association" "tfer--subnet-0855a5fdbf08d2dfa" {
  route_table_id = "${data.terraform_remote_state.route_table.outputs.aws_route_table_tfer--rtb-081382472ebece81b_id}"
  subnet_id      = "${data.terraform_remote_state.subnet.outputs.aws_subnet_tfer--subnet-0855a5fdbf08d2dfa_id}"
}

resource "aws_route_table_association" "tfer--subnet-09511696b31bdcc00" {
  route_table_id = "${data.terraform_remote_state.route_table.outputs.aws_route_table_tfer--rtb-027963074fccf1b55_id}"
  subnet_id      = "${data.terraform_remote_state.subnet.outputs.aws_subnet_tfer--subnet-09511696b31bdcc00_id}"
}

resource "aws_route_table_association" "tfer--subnet-0c1a91c45f395a6d7" {
  route_table_id = "${data.terraform_remote_state.route_table.outputs.aws_route_table_tfer--rtb-081382472ebece81b_id}"
  subnet_id      = "${data.terraform_remote_state.subnet.outputs.aws_subnet_tfer--subnet-0c1a91c45f395a6d7_id}"
}

resource "aws_route_table_association" "tfer--subnet-0d6c63cf0d3b5791c" {
  route_table_id = "${data.terraform_remote_state.route_table.outputs.aws_route_table_tfer--rtb-027963074fccf1b55_id}"
  subnet_id      = "${data.terraform_remote_state.subnet.outputs.aws_subnet_tfer--subnet-0d6c63cf0d3b5791c_id}"
}

resource "aws_route_table_association" "tfer--subnet-0f1321ab1347abae4" {
  route_table_id = "${data.terraform_remote_state.route_table.outputs.aws_route_table_tfer--rtb-027963074fccf1b55_id}"
  subnet_id      = "${data.terraform_remote_state.subnet.outputs.aws_subnet_tfer--subnet-0f1321ab1347abae4_id}"
}

resource "aws_route_table_association" "tfer--subnet-0f769f16002cdabd0" {
  route_table_id = "${data.terraform_remote_state.route_table.outputs.aws_route_table_tfer--rtb-081382472ebece81b_id}"
  subnet_id      = "${data.terraform_remote_state.subnet.outputs.aws_subnet_tfer--subnet-0f769f16002cdabd0_id}"
}
