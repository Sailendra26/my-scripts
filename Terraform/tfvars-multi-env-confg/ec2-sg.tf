resource "aws_instance" "ec2-server" {
    ami = local.ami_id
    instance_type = var.instance_type
    vpc_security_group_ids = [aws_security_group.my-sg.id]

    tags = merge(local.common_tags,
        {
            Name = "${local.common_name}-ec2"
        }

    )

}

resource "aws_security_group" "my-sg" {
    name = "${local.common_name}-tfvars-sg" # security group name 

    egress {
        from_port        = 0 # from port 0 to to port 0 means all ports
        to_port          = 0 
        protocol         = "-1" # -1 means all protocols
        cidr_blocks      = ["0.0.0.0/0"] # internet
    }

    ingress {
        from_port        = 0 # from port 0 to to port 0 means all ports
        to_port          = 0 
        protocol         = "-1" # -1 means all protocols
        cidr_blocks      = ["0.0.0.0/0"] # internet
    }

    tags = merge(local.common_tags,
    {

        Name = "${local.common_name}-my-tfvars" # this is tage name for the security group
    }
    )

}