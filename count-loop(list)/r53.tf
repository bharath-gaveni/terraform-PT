resource "aws_route53_record" "Roboshop" {
  count = length(var.ec2instance_names)
  zone_id = var.zone_id
  name    = "${var.ec2instance_names[count.index]}.${var.domain_name}" #mongodb.bharathgaveni.fun
  type    = "A"
  ttl     = 1
  allow_overwrite = true
  records = [aws_instance.terraform[count.index].private_ip]
}