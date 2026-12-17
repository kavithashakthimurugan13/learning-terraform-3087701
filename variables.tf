variable "instance_type" {
 description = "Type of EC2 instance to provision"
 default     = "t3.nano"
}

variable "ami_filter" {
  description = "name filter for AMI"
  type = object({
    name = string
    owner = string
   })
  default = {
    name   = "name"
    values = ["al2023-ami-2023.*-x86_64"]
    owner = "amazon"
}
}

variable "environment"{
  description = "deployment environment"
  type = object ({
    name           = string
    network_prefix = string

  })
  default = {
    name = "dev"
    network_prefix = "10.0"
  }
}

variable "min_size" {
  description = "Minimum number of instances in the ASG"
  default = 1
}
variable "max_size" {
  description = "Maximum number of instances in the ASG"
  default = 2
}
