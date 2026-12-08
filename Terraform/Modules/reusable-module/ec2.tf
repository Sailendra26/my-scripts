resource "aws_instance" "this" {
    ami = var.ami_id
    instance_type = var.instance_type_name

    tags = var.ec2-tag-name

}