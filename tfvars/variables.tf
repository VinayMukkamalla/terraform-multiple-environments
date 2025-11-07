variable "project" {
  default = "roboshop"
}

variable "environment" {
  type = string
}

variable "ami"{

  default = "ami-09c813fb71547fc4f"
}

variable "instance_type"{

  default = "t3.micro"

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