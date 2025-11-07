resource "aws_instance" "terraform" {
  ami           = var.ami
  instance_type = lookup(var.instance_type, terraform.workspace)   # lookup(map, key, default)
  vpc_security_group_ids = [aws_security_group.terraform_security_group.id]

  tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name}-"
    }
  )
}

resource "aws_security_group" "terraform_security_group"{
    name =  "${local.common_name}-workspace"  # security group name
    # description = ""
    # vpc_id = ""

    egress {
      
      from_port  = var.egress_from_port  # 0 means allow all ports alls ports
      to_port    = var.egress_to_port
      protocol   = "-1"  # all protocols
      cidr_blocks = ["0.0.0.0/0"]

    }

    ingress {
      
      from_port  = var.ingress_from_port  # 0 means allow all ports alls ports
      to_port    = var.ingress_to_port
      protocol   = "-1"  # all protocols
      cidr_blocks = ["0.0.0.0/0"]

    }


    tags = merge(
    local.common_tags,
    {
      Name = "${local.common_name}-tfvars-multi-env"
    }
  ) 

  # ingress = []
  # egress = []

}