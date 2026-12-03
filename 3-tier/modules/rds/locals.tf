locals{
    db_subnet_grp_name = "${var.environment}_${var.rds_conf.db_subnet_name}"
    rds_name = "${var.environment}_rds_tf"
}