locals {
    alb_name = "${var.environment}-asg-tf"
    tg_name = "${var.environment}-tg-tf"

    tags = {
        environment = var.environment
    }
    

}