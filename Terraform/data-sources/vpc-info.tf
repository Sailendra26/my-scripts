#)Example-1: Suppose multiple VPCs exist in an AWS account. How can you retrieve a specific VPC id?


data "aws_vpc" "your_vpc" {
    filter {
      name = "tag:Name"
      values = ["Megham-vpc-default"]
    }
}

