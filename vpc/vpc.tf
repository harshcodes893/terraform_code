resource "aws_vpc" "tfer--vpc-0c9994ec4c9c04749" {
  assign_generated_ipv6_cidr_block     = "false"
  cidr_block                           = "10.8.32.0/22"
  enable_dns_hostnames                 = "true"
  enable_dns_support                   = "true"
  enable_network_address_usage_metrics = "false"
  instance_tenancy                     = "default"
  ipv6_netmask_length                  = "0"

  tags = {
    AWS_Solutions             = "CustomControlTowerStackSet"
    Country                   = "Jakarta"
    Environment               = "UAT"
    Name                      = "sd-jakarta-Indonesia-CMS-UAT-vpc"
    Project                   = "CMS"
    STNOStatus-VPC-Error      = "2023-10-12T05:59:57Z: An error occurred (Resource.AlreadyAssociated) when calling the AssociateTransitGatewayRouteTable operation: Transit Gateway Attachment tgw-attach-0d7c12d5161b26f08 is already associated to a route table."
    STNOStatus-VPCAssociation = "2023-10-12T05:58:59Z: VPC has been associated with the Transit Gateway Routing Table/Domain"
    STNOStatus-VPCAttachment  = "2023-10-12T05:57:36Z: VPC has been attached to the Transit Gateway"
    STNOStatus-VPCPropagation = "2023-10-12T05:59:00Z: VPC RT propagation has been enabled to the Transit Gateway Routing Table/Domain"
    Service                   = "Common Master"
  }

  tags_all = {
    AWS_Solutions             = "CustomControlTowerStackSet"
    Country                   = "Jakarta"
    Environment               = "UAT"
    Name                      = "sd-jakarta-Indonesia-CMS-UAT-vpc"
    Project                   = "CMS"
    STNOStatus-VPC-Error      = "2023-10-12T05:59:57Z: An error occurred (Resource.AlreadyAssociated) when calling the AssociateTransitGatewayRouteTable operation: Transit Gateway Attachment tgw-attach-0d7c12d5161b26f08 is already associated to a route table."
    STNOStatus-VPCAssociation = "2023-10-12T05:58:59Z: VPC has been associated with the Transit Gateway Routing Table/Domain"
    STNOStatus-VPCAttachment  = "2023-10-12T05:57:36Z: VPC has been attached to the Transit Gateway"
    STNOStatus-VPCPropagation = "2023-10-12T05:59:00Z: VPC RT propagation has been enabled to the Transit Gateway Routing Table/Domain"
    Service                   = "Common Master"
  }
}
