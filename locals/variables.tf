variable "amid" {
    type = string
    default = "ami-09c813fb71547fc4f"
}

variable "instance_type" {
    type = string
    default = "t3.micro"
}

variable "project" {
    default = "roboshop"
}

variable "Environment" {
    default = "DEV"
}

# variable "resource_name" {
#     default = "${var.project}-${var.Environment}"
# }

variable "ec2_instance_common_tags" {
    type = map
  default = {
    Terraform = "true"
    Project = "Roboshop"
    Environment = "Dev"
  }
}

data "aws_ami" "bharathdevops" {
    owners           = ["973714476881"]
    most_recent      = true

  filter {
    name   = "name"
    values = ["RHEL-9-DevOps-Practice"]
  }

      filter {
    name   = "root-device-type"
    values = ["ebs"]
  }

  filter {
    name   = "virtualization-type"
    values = ["hvm"]
  }
}

variable "SG_name" {
    type = string
    default = "allow-all-security-group" 
}


variable "Display_SG_tag" {
    type = map
    default = {
        Name = "Display-allow-all"
        Description = "this is the name that will display for SG and attach to ec2 instance"
    }
}

variable "ingress_from_port" {
    type = number
    default = 0
}

variable "ingress_to_port" {
    type = number
    default = 0
}

variable "egress_from_port" {
    type = number
    default = 0
}

variable "egress_to_port" {
    type = number
    default = 0
}


variable "cdir" {
    type = list
    default = [ "0.0.0.0/0" ]
}

variable "protocol" {
    type = string
    default = "-1"
}

