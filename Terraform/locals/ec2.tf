resource "aws_instance" "ec2-server" {

    ami = local.ami_id
    instance_type = local.instance_type

    tags = local.ec2-tags


}