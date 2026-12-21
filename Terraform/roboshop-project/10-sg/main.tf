module "sg" {
    count = length(var.sg_names)
    source = "../sg-module"
    project_name = var.project_name
    environment = var.environment
    description = "created for ${var.sg_names[count.index]}"
    sg_name = var.sg_names[count.index]
    vpc_id = local.vpc_id
}