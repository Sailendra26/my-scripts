module "ec2-module" {

    source = "../reusable-ec2-module-1"

    ami_id = var.ami_id
    instance_type_name = var.instance_type_name
    ec2-tag-name = var.ec2-tag-name
}

output "pub_ip" {
    value = module.ec2-module.public_ip
}

output "priv_ip" {
    value = module.ec2-module.private_ip
}

output "inst_id" {
    value = module.ec2-module.instance_id
}