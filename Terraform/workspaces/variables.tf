variable "instance_type" {
    type = map 
    default = {
        dev = "t3.micro"
        prod = "t3.small"

    }
    
}

variable "project" {
    type = string
    default = "roboshop"
  
}