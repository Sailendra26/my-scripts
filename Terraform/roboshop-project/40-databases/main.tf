resource "aws_instance" "database" {
  for_each = local.databases

  ami                    = local.ami_id
  instance_type          = "t3.micro"
  vpc_security_group_ids = [each.value.sg_id]
  subnet_id              = local.database_subnet_id

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name_suffix}-${each.key}"
    }
  )
}

resource "terraform_data" "database" {
  for_each = aws_instance.database

  triggers_replace = [
    each.value.id
  ]

  connection {
    type     = "ssh"
    user     = "ec2-user"
    password = "DevOps321"
    host     = each.value.private_ip
  }

  provisioner "file" {
    source      = "bootstrap.sh"
    destination = "/tmp/bootstrap.sh"
  }

  provisioner "remote-exec" {
    inline = [
      "chmod +x /tmp/bootstrap.sh",
      "sudo sh /tmp/bootstrap.sh ${each.key}"
    ]
  }
}