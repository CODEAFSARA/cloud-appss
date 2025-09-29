variable "aws_region" { default = "us-east-1" }
variable "cluster_name" { default = "devops-cluster" }
variable "node_group_name" { default = "devops-node-group" }
variable "node_instance_type" { default = "t3.medium" }
variable "node_desired_capacity" { default = 2 }
variable "node_min_capacity" { default = 1 }
variable "node_max_capacity" { default = 3 }
