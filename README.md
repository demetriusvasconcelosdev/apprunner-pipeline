# CI/CD com GitHub Actions para AWS App Runner e Terraform

Verify an App Runner staging release before promoting its image to production.

## Run locally

Use Terraform 1.6+. Validate locally with `terraform init -backend=false` and `terraform validate`.

Manual workflow. Requires GitHub dev and prod environments with DEPLOY_ROLE for OIDC, STATE_BUCKET for an existing S3 backend in us-east-1, and an immutable public ECR image serving /health on port 8080. Protect prod with required reviewers. Running this workflow provisions billable resources.
