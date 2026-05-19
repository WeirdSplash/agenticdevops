terraform {
  required_version = ">= 1.0"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }
}

provider "aws" {
  region = var.aws_region
}

# BUG #13: Missing VPC configuration for proper networking
resource "aws_ecs_cluster" "app" {
  name = "agentic-devops-cluster"
}

resource "aws_ecs_task_definition" "app" {
  family                   = "agentic-devops-task"
  network_mode             = "awsvpc"
  requires_compatibilities = ["FARGATE"]
  cpu                      = "256"
  memory                   = "512"

  container_definitions = jsonencode([
    {
      name      = "app"
      # BUG #14: Image URI is incorrect/incomplete
      image     = "app:latest"
      essential = true
      portMappings = [
        {
          containerPort = 3000
          hostPort      = 3000
          protocol      = "tcp"
        }
      ]
      # BUG #15: Missing environment variables for app config
      environment = []
      # BUG #16: No logging configured
      logConfiguration = {
        logDriver = "awslogs"
        options = {
          "awslogs-group"         = aws_cloudwatch_log_group.app.name
          "awslogs-region"        = var.aws_region
          "awslogs-stream-prefix" = "ecs"
        }
      }
    }
  ])
}

resource "aws_cloudwatch_log_group" "app" {
  name              = "/ecs/agentic-devops"
  retention_in_days = 7
}

# BUG #17: Missing security group for proper access control
resource "aws_security_group" "app" {
  name = "agentic-devops-sg"
  # BUG #18: No ingress rules defined - app will be unreachable
  
  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}

resource "aws_ecs_service" "app" {
  name            = "agentic-devops-service"
  cluster         = aws_ecs_cluster.app.id
  task_definition = aws_ecs_task_definition.app.arn
  desired_count   = 1
  launch_type     = "FARGATE"

  # BUG #19: Missing network configuration
  # network_configuration required for FARGATE

  # BUG #20: No load balancer configuration for public access
}

output "cluster_name" {
  value = aws_ecs_cluster.app.name
}

output "service_name" {
  value = aws_ecs_service.app.name
}
