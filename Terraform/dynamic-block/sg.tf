resource "aws_security_group" "my-group" {

    name = "terraform-sg" # security group name 

    egress {
        from_port        = 0 # from port 0 to to port 0 means all ports
        to_port          = 0 
        protocol         = "-1" # -1 means all protocols
        cidr_blocks      = ["0.0.0.0/0"] # internet
    }

    dynamic "ingress" {
        for_each = toset(var.ingress-ports) # converting list to set

        content {
            from_port        = ingress.value # from port 0 to to port 0 means all ports
            to_port          = ingress.value
            protocol         = "tcp" #  TCP protocol only
            cidr_blocks      = ["0.0.0.0/0"] # internet
        }
        
    }

    tags = {

        Name = "dynamic-block-sg" # this is tage name for the security group
    }

}