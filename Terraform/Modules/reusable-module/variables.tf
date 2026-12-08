variable "ami_id" {
    type = string
}

variable "instance_type_name" {
    type = string
    default = "t3.micro"
    validation {
      condition = contains(["t3.micro", "t3.small"],var.instance_type_name)
      error_message = "please use any of these two as instance type"
    }
}

variable "ec2-tag-name" {
    type = map 
    default = {}
}