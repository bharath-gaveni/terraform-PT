variable "ec2instance_names" {
    type = list
    default = [ "mongodb","redis","mysql","rabbitmq" ]
}

variable "zone_id" {
    type = string
    default = "Z00567342XXYQ4M01AREL" 
}

variable "domain_name" {
    type = string
    default = "bharathgaveni.fun"
}

