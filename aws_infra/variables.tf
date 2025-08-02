variable "env" {
    description = "This is env for infra"
    type = string
}

variable "ami_id" {
    type = string
    description = "AMI ID for the EC2 instance"
}

variable "instance_type" {
    type = string
    description = "Instance type for the EC2 instance"
}

variable "instance_count" {
    description = "This is the number of instances"
    type = number  
}