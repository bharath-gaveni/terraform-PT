locals {
  resource_name = "${var.project}-${var.Environment}"
  ec2_whole_tag=merge(
    var.ec2_instance_common_tags,
    {
      Name = local.resource_name
    }
  )
}