resource "aws_launch_template" "example" {
  name_prefix   = "example"
  image_id      = "ami-0d53d72369335a9d6"
  instance_type = "t3.micro"
  user_data     = base64encode(file("${path.module}/install_apache.sh"))
}

resource "aws_autoscaling_group" "example" {
  availability_zones = ["us-west-1a"] # AZ(s) within us-west-1
  desired_capacity   = 1
  max_size           = 2
  min_size           = 1

  load_balancers = [aws_elb.example.name]
  launch_template {
    id      = aws_launch_template.example.id
    version = "$Latest"
  }
}

# Create a new load balancer
resource "aws_elb" "example" {
  name               = "example-elb"
  availability_zones = ["us-west-1a"]

  health_check {
    healthy_threshold   = 2
    unhealthy_threshold = 2
    timeout             = 5
    target              = "HTTP:80/"
    interval            = 30
  }

  listener {
    instance_port     = 80
    instance_protocol = "http"
    lb_port           = 80
    lb_protocol       = "http"
  }
}
