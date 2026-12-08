variable "ami_id" {
    type = string
    default = "ami-0055977a6e828a4f4"
}

variable "instance_type_name" {
    type = string
    default = "t3.micro"
}

variable "ec2-tag-name" {
    type = map 
    default = {
        Name = "roboshop"
    }
}
