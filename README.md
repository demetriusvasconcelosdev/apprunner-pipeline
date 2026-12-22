# CI/CD com GitHub Actions para AWS App Runner e Terraform

Verify an App Runner staging release before promoting its image to production.

## Run locally

Use Terraform 1.6+. Validate locally with `terraform init -backend=false` and `terraform validate`.

Manual workflow. Requires GitHub dev and prod environments with DEPLOY_ROLE for OIDC, STATE_BUCKET for an existing S3 backend in us-east-1, and an immutable public ECR image serving /health on port 8080. Protect prod with required reviewers. Running this workflow provisions billable resources.

## Project structure

The root module separates provider versions, validated inputs, resources and outputs. The manual workflow checks the health endpoint in dev before starting prod. Use unique version tags and enforce tag immutability in the registry.

## Verification

Run `terraform fmt -check -recursive`, `terraform init -backend=false` and `terraform validate` without deploying resources.

<!-- fluxo -->
## Exemplo de execução

A configuração separa os ambientes de desenvolvimento e produção. O fluxo manual verifica `/health` em desenvolvimento antes da promoção da imagem. A captura mostra a validação local do Terraform, sem criar recursos na AWS.

![Validação da configuração do App Runner](docs/fluxo/1.png)
<!-- /fluxo -->
