locals {
    
    public_subnet_name = "${var.vpc_conf.public_subnet_name}"
    private_subnet_name = "${var.vpc_conf.private_subnet_name}"
    rds_subnet_name = "${var.vpc_conf.private_subnet_name}"
    igw_name = "${var.environment}_igw"
    public_rt_name = "${var.environment}_public_rt"
    private_rt_name = "${var.environment}_private_rt"
    nat_name = "${var.environment}_nat"

    public_subnet_count = length(var.vpc_conf.public_subnet_cidr)
    app_subnet_count = length(var.vpc_conf.private_subnet_app_cidr)
    rds_subnet_count = length(var.vpc_conf.private_subnet_rds_cidr)
}