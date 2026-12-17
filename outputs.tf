output "endpoint" { value = "https://${aws_apprunner_service.release.service_url}/health" }
