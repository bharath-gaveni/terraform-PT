variable "ec2instance_names" {
# /*     default = {
#         mongodb = "t3.micro"
#         redis = "t3.micro"
#         mysql = "t3.small"
#     } */
# /*     default = {
#         mongodb = {
#             instance_type = "t3.micro" #each.value.instance_type
#             ami = "f345345nf30nf30" #each.value.ami
#         }
#         redis = "t3.small"
#         mysql = "t3.large"
#     } */
}

variable "zone_id" {
    type = string
    default = "Z00567342XXYQ4M01AREL" 
}

variable "domain_name" {
    type = string
    default = "bharathgaveni.fun"
}

