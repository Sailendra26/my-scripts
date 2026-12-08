resource "aws_instance" "ec2-server" {

    ami = local.ami_id
    instance_type = lookup(var.instance_type,terraform.workspace)

    tags = merge(local.common_tags,
    {
        Name = "${local.common_name}-workspace"
    })

}

resource "aws_security_group" "my-sg" {
    name = "${local.common_name}-workspace-sg"
    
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
        Name = "${local.common_name}-workspace-sgtag"
    })

}