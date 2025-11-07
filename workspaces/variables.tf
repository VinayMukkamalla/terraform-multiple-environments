variable "project" {
  default = "roboshop"
}

variable "environment" {
  type = map 
  default = {
    prod = "prod"
    dev = "dev"
  }
}

variable "ami"{

  default = "ami-09c813fb71547fc4f"
}

variable "instance_type"{

  type = map 
  default = {
    prod = "t3.small"
    dev = "t3.micro"
  }

}




variable "egress_from_port"{
  type = number
  default = 0
}
variable "egress_to_port"{
  type = number
  default = 0
}

variable "ingress_from_port"{
  type = number
  default = 0
}
variable "ingress_to_port"{
  type = number
  default = 0
}

variable "cidr_block"{
  type = list
  default = ["0.0.0.0/0"]

}

variable "sg_tags"{
  type = map
  default = {  
       
       Name = "allow_all_tags"
    
    } 
}


# terrafor data types : string, number, list, map, bool  