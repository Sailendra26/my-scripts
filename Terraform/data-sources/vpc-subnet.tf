#)Example-2: Use an existing VPC while creating a subnet

data "aws_vpc" "default-vpc-name" {
    default = true
}

resource "aws_subnet" "my-subnet" {
    vpc_id = data.aws_vpc.default_vpc_name.id # Tells AWS inside which VPC to create the subnet
    cidr_block = "172.31.96.0/20" # Tells AWS which IP address range
}