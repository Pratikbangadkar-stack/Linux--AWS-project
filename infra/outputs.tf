output "instance_id" {
  value = aws_instance.lab.id
}

output "region" {
  value = var.aws_region
}

output "log_group" {
  value = aws_cloudwatch_log_group.lab.name
}
