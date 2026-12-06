resource "aws_instance" "ec2-server" {
    ami = "ami-0055977a6e828a4f4"
    instance_type = "t3.micro"

    tags = {
        Name = "provisioners-practice"
    }

    provisioner "local-exec" {
        command = "echo ${self.public_ip}"
      
    }


    connection {
      type     = "ssh"
      user     = "ec2-user"
      password = "DevOps321"
      host     = self.public_ip
    }

    provisioner "remote-exec" {

        inline = [ 
            "sudo dnf install nginx -y",
            "sudo systemctl start nginx"
         ] 
      
    }

# This block executes only during the time when you perform terraform destroy 
    provisioner "remote-exec"{
        inline = [ 
            "sudo systemctl stop nginx",
            "echo successffully stopped nginx server"
         ]
        when = destroy
      
    }

    
      
}

    
