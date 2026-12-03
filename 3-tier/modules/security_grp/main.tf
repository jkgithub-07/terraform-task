# SECURITY GROUPS (ALB , ASG , RDS)
# ALB 
resource "aws_security_group" "alb_sg" {
  name        = local.alb_sg_name
  description = var.sg_conf.desc
  vpc_id      = var.vpc_id

  tags = merge(local.tags,{
    Name = local.alb_sg_name
  })
}

resource "aws_vpc_security_group_ingress_rule" "alb_ingress_1" {
  count = local.alb_count
  security_group_id = aws_security_group.alb_sg.id
  cidr_ipv4         = var.sg_conf.alb_ingress_rules[count.index].cidr
  from_port         = var.sg_conf.alb_ingress_rules[count.index].from_port
  ip_protocol       = var.sg_conf.ip_protocol
  to_port           = var.sg_conf.alb_ingress_rules[count.index].to_port

}

resource "aws_vpc_security_group_egress_rule" "alb_egress" {
  security_group_id = aws_security_group.alb_sg.id
  cidr_ipv4         = var.internet_cidr
  ip_protocol       = var.sg_conf.all_ports # semantically equivalent to all ports
}

# ASG
resource "aws_security_group" "asg_sg" {
  name        = local.asg_sg_name
  description = var.sg_conf.desc
  vpc_id      = var.vpc_id

  tags = merge(local.tags,{
    Name = local.asg_sg_name
  })
}

resource "aws_vpc_security_group_ingress_rule" "asg_ingress_1" {
  count = local.asg_count

  security_group_id = aws_security_group.asg_sg.id
  referenced_security_group_id = aws_security_group.alb_sg.id  #  (Optional) Source security group that is referenced in the rule.
  from_port         = var.sg_conf.asg_ingress_rules[count.index].from_port
  ip_protocol       = var.sg_conf.ip_protocol
  to_port           = var.sg_conf.asg_ingress_rules[count.index].to_port
}


resource "aws_vpc_security_group_egress_rule" "asg_egress" {
  security_group_id = aws_security_group.asg_sg.id
  cidr_ipv4         = var.internet_cidr
  ip_protocol       = var.sg_conf.all_ports # semantically equivalent to all ports
}

# RDS
resource "aws_security_group" "rds_sg" {
  name        = local.rds_sg_name
  description = var.sg_conf.desc
  vpc_id      = var.vpc_id

  tags = merge(local.tags,{
    Name = local.rds_sg_name
  })
}

resource "aws_vpc_security_group_ingress_rule" "rds_ingress_1" {
  count = local.rds_count
  security_group_id = aws_security_group.rds_sg.id
  referenced_security_group_id = aws_security_group.asg_sg.id
  from_port         = var.sg_conf.rds_ingress_rules[count.index].from_port
  ip_protocol       = var.sg_conf.ip_protocol
  to_port           = var.sg_conf.rds_ingress_rules[count.index].to_port
}

resource "aws_vpc_security_group_egress_rule" "rds_egress" {
  security_group_id = aws_security_group.rds_sg.id
  referenced_security_group_id = aws_security_group.asg_sg.id
  ip_protocol       = var.sg_conf.all_ports # semantically equivalent to all ports
}