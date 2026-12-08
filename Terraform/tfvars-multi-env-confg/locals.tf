locals {
    ami_id = "ami-0055977a6e828a4f4"
    common_name = "${var.project}-${var.environment}"
    common_tags = {
        Project = var.project
        Terraform = "true"
    }
}