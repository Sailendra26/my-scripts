locals {

  ami_id = "ami-0055977a6e828a4f4"

  instance_type = "t3.micro"

  common_name = "${var.Project}-${var.Environment}" # rboshop-dev

  ec2-tags = merge(var.common_tags,
  {
    Name = "${local.common_name}-ec2"
  })

  
}