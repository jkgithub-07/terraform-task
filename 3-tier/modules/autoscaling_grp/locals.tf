locals {
    asg_name = "${var.environment}_asg_tf"
    launch_template_name = "${var.environment}_lt_tf"
    instance_profile_name = "${var.environment}_instance_profile_tf"
    user_data = filebase64("${path.module}/user_data.sh")

    tags = {
        environment = var.environment
    }

    desired_capacity = 2
    max_size = 2
    min_size = 2



}