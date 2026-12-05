variable "common_tags" {
    type = map
    default = {
        Project = "roboshop"
        Environment = "dev"
    }
  
}

variable "Project" {
    type = string
    default = "roboshop"
  
}

variable "Environment" {
    type = string
    default = "dev"
  
}