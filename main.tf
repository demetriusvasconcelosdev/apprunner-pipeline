variable "environment" { type = string }
variable "image" { type = string }
resource "aws_apprunner_service" "release" {
  service_name = "demo-${var.environment}"
  source_configuration {
    auto_deployments_enabled = false
    image_repository {
      image_identifier      = var.image
      image_repository_type = "ECR_PUBLIC"
      image_configuration { port = "8080" }
    }
  }
  health_check_configuration {
    protocol = "HTTP"
    path     = "/health"
  }
}
output "endpoint" { value = "https://${aws_apprunner_service.release.service_url}/health" }
