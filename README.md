# Example Repo

[![infracost](https://img.shields.io/endpoint?url=https://dashboard.api.infracost.io/shields/json/ff15881f-1875-469d-9e09-b9a9227ac666/repos/9e8497eb-7d38-4503-9359-9e406566ea13/branch/075f9e51-5eb3-485f-a5b9-67a5570c79a8)](https://dashboard.infracost.io/org/infracost/repos/9e8497eb-7d38-4503-9359-9e406566ea13?tab=branches)

Use our [Get Started](https://www.infracost.io/docs) guide and the example projects in this repo to see how Infracost works.

## Examples

The AWS examples contain an EC2 instance, Lambda function, RDS MySQL database, and EKS cluster. The Azure and Google examples contain similar resources for those clouds.

| IaC Tool | Path |
|----------|------|
| Terraform | [terraform/aws](terraform/aws), [terraform/azure](terraform/azure), [terraform/google](terraform/google) |
| CloudFormation | [cloudformation](cloudformation) |
| CDK (TypeScript) | [cdk-typescript](cdk-typescript) |
| CDK (JavaScript) | [cdk-javascript](cdk-javascript) |
| CDK (Python) | [cdk-python](cdk-python) |
| Kubernetes | [kubernetes](kubernetes) |
| Kustomize | [kustomize](kustomize) |
| Helm | [helm](helm) |
| Bicep | [bicep](bicep) |

## App code examples

Infracost also checks the AI model calls in application code. Each example in [app-code](app-code) is the same small support assistant, which drafts replies with OpenAI and summarises tickets with Anthropic.

| Language | Path | Models |
|----------|------|--------|
| Python | [app-code/python](app-code/python) | `gpt-4o`, `claude-sonnet-4-6` |
| TypeScript | [app-code/typescript](app-code/typescript) | `gpt-5.5`, `claude-haiku-4-5` |
| Go | [app-code/go](app-code/go) | `gpt-5.5`, `claude-sonnet-4-6` |
| Java | [app-code/java](app-code/java) | `gpt-5.5`, `claude-sonnet-4-6` |

The Python example calls `gpt-4o`, which OpenAI has deprecated, so Infracost flags it. The others use current models and pass.
