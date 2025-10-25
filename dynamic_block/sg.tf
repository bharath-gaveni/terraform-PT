resource "aws_security_group" "allow_all" {
  name   = "allow-all-security-group"
  tags = {
    Name = "Display-allow-all"
  }
  dynamic "ingress" {
    for_each = toset(var.ports)
    content {
    from_port        = ingress.value
    to_port          = ingress.value
    protocol         = "tcp"
    cidr_blocks      = ["0.0.0.0/0"]
    }
  }
    egress {
    from_port        = 0 # allow all ports in to the server like ssh http https 
    to_port          = 0 # allow all ports out of the server like ssh http https
    protocol         = "-1" # all protocols allowed 
    cidr_blocks      = ["0.0.0.0/0"] # all systems can connect from internet to this newly created server
  }
}

