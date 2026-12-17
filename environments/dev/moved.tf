moved {
    from = module.blog_vpc
    to   = module.dev.module.blog_vpc
}

moved {
    from = module.blog
    to   = module.dev.module.blog
}

moved {
    from = module.blog_alb
    to   = module.dev.module.blog_alb
}

moved {
    from = aws_lb_target_group.blog
    to   = module.dev.module.aws_lb_target_group.blog
}

moved {
    from = module.blog_autoscaling
    to   = module.dev.module.blog_autoscaling
}