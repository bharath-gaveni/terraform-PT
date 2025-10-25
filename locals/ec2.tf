resource "aws_instance" "terraform" {
  ami           = var.amid
  instance_type = var.instance_type
  vpc_security_group_ids = [aws_security_group.allow_all.id]

  tags = local.ec2_whole_tag
}


resource "aws_security_group" "allow_all" {
  name   = "${local.resource_name}-allow-all-security-group"
  tags = local.ec2_whole_tag

  ingress {
    from_port        = var.ingress_from_port
    to_port          = var.ingress_to_port
    protocol         = var.protocol
    cidr_blocks      = var.cdir
  }

    egress {
    from_port        = var.egress_from_port # allow all ports in to the server like ssh http https 
    to_port          = var.egress_to_port# allow all ports out of the server like ssh http https
    protocol         = var.protocol # all protocols allowed 
    cidr_blocks      = var.cdir # all systems means any ips can connect from internet to this newly created server
  }
}