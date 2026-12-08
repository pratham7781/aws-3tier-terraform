output "app_url" {
  description = "Open this in your browser"
  value       = "http://${module.alb.alb_dns_name}"
}

output "asg_name" {
  value = module.asg.asg_name
}

output "rds_endpoint" {
  value = module.rds.db_endpoint
}

output "rds_master_secret_arn" {
  description = "Secrets Manager secret holding the DB admin password"
  value       = module.rds.master_secret_arn
}

output "sns_topic_arn" {
  value = module.monitoring.sns_topic_arn
}
