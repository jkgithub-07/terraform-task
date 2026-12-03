locals {
    alb_sg_name = "${var.environment}_alb_sg"
    asg_sg_name = "${var.environment}_asg_sg"
    rds_sg_name = "${var.environment}_rds_sg"

    tags = {
        environment = var.environment
    }

    rds_count = length(var.sg_conf.rds_ingress_rules)
    asg_count = length(var.sg_conf.asg_ingress_rules)
    alb_count = length(var.sg_conf.alb_ingress_rules)
}