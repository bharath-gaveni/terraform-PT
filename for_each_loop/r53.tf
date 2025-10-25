resource "aws_route53_record" "Roboshop" {
  for_each = aws_instance.terraform
  zone_id = var.zone_id
  name    = "${each.key}.${var.domain_name}" #mongodb.bharathgaveni.fun
  type    = "A"
  ttl     = 1
  allow_overwrite = true
  records = [each.value.private_ip]
}