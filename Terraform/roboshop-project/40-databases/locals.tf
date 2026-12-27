locals {
  ami_id             = var.ami_id
  common_name_suffix = "${var.project_name}-${var.environment}"

  databases = {
    mongodb = {
      sg_id = data.aws_ssm_parameter.mongodb_sg_id.value
    }
    redis = {
      sg_id = data.aws_ssm_parameter.redis_sg_id.value
    }
    rabbitmq = {
      sg_id = data.aws_ssm_parameter.rabbitmq_sg_id.value
    }
  }

  database_subnet_id = split(",", data.aws_ssm_parameter.database_subnet_ids.value)[0]
  common_tags = {
    Project     = "roboshop"
    Environment = "dev"
    Terraform   = true
  }
}