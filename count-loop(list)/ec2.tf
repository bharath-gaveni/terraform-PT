resource "aws_instance" "terraform" {
  count = length(var.ec2instance_names)
  ami           = "ami-09c813fb71547fc4f"
  instance_type = "t3.micro"
  vpc_security_group_ids = [aws_security_group.allow_all.id]

  tags = {
    Name = var.ec2instance_names[count.index]
    Terraform = "true"
    Project = "Roboshop"
  }
}


resource "aws_security_group" "allow_all" {
  name   = "allow-all-security-group"
  tags = {
    Name = "Display-allow-all"
  }
  ingress {
    from_port        = 0
    to_port          = 0
    protocol         = "-1"
    cidr_blocks      = ["0.0.0.0/0"]
  }
    egress {
    from_port        = 0 # allow all ports in to the server like ssh http https 
    to_port          = 0 # allow all ports out of the server like ssh http https
    protocol         = "-1" # all protocols allowed 
    cidr_blocks      = ["0.0.0.0/0"] # all systems can connect from internet to this newly created server
  }
}