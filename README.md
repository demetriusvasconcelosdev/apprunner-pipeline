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
## Regras de promoção da imagem

| Etapa | Condição técnica | Efeito |
| --- | --- | --- |
| Disparo | O fluxo manual recebe `image`. A [validação](variables.tf) exige uma imagem pública do ECR com tag explícita diferente de `latest`. | A mesma referência de imagem segue para os dois ambientes. A imutabilidade da tag depende do registro. |
| Desenvolvimento | O ambiente `dev` assume a função `DEPLOY_ROLE` por OIDC e inicializa o estado em `dev/app.tfstate`. | O fluxo valida, gera o plano e aplica o arquivo de plano salvo. |
| Verificação | O [serviço](main.tf) escuta na porta 8080. O fluxo consulta `/health` com `curl --fail --retry 6 --retry-delay 10`. | Uma falha final reprova a etapa e bloqueia a promoção. |
| Produção | O trabalho `prod` depende do sucesso de `dev` e usa `prod/app.tfstate`. | O fluxo repete plano, aplicação e verificação de saúde. Uma falha após a aplicação não dispara reversão automática. |

O backend S3 usa o bucket configurado em `STATE_BUCKET`. A concorrência é controlada pelo grupo `apprunner-release`. O App Runner tem implantação automática desativada. Aprovações adicionais dependem das proteções configuradas nos ambientes do GitHub.

## Exemplo de execução

A configuração separa os ambientes de desenvolvimento e produção. O fluxo manual verifica `/health` em desenvolvimento antes da promoção da imagem. A captura mostra a validação local do Terraform, sem criar recursos na AWS.

![Validação da configuração do App Runner](docs/fluxo/1.png)
<!-- /fluxo -->
