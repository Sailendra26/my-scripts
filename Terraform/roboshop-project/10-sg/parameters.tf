resource "aws_ssm_parameter" "sg_id" {
  count = length(var.sg_names)
  # /roboshop/dev/shipping_sg_id
  # /roboshop/dev/mongodb_sg_id etc..
  name  = "/${var.project_name}/${var.environment}/${var.sg_names[count.index]}_sg_id" 
  type  = "String"
  value = module.sg[count.index].sg_id
}