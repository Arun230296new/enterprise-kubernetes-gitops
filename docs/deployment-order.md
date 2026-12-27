# Deployment Order

## Phase 1 — AWS infrastructure

Use Repo 2 to provision the required AWS infrastructure.

Required components:
- VPC and subnets
- EKS cluster and managed node group
- ECR repositories
- IAM roles and policies
- RDS MySQL
- AWS Load Balancer Controller prerequisites
- Secrets Manager
- External Secrets Operator prerequisites

## Phase 2 — Platform components

Install and configure:
1. AWS Load Balancer Controller
2. Argo CD
3. External Secrets Operator
4. Argo Rollouts
5. Monitoring and logging components

Confirm that the required CRDs and controllers are ready before syncing dependent applications.

## Phase 3 — GitOps bootstrap

1. Confirm the GitOps repository is accessible.
2. Apply bootstrap/root-application.yaml.
3. Confirm the enterprise-platform AppProject exists.
4. Confirm the ApplicationSet creates the six application environments.
5. Confirm the environment Applications are registered.

## Phase 4 — Secrets

Create the AWS Secrets Manager entries:

- enterprise-three-tier/dev/database
- enterprise-three-tier/qa/database
- enterprise-three-tier/prod/database

Each secret must contain:
- username
- password
- database
- host
- port

Confirm External Secrets creates backend-database-secret in each namespace.

## Phase 5 — Application deployment

1. Publish frontend and backend images to ECR.
2. Confirm the configured image tags exist.
3. Sync DEV.
4. Verify frontend and backend health.
5. Sync QA and run application tests.
6. Promote the approved release to PROD.

## Phase 6 — Production checks

Verify:
- Application health endpoints
- RDS connectivity
- Ingress routing
- TLS certificate
- CloudFront and WAF integration
- Monitoring and alerts
- Rollout status and rollback procedure

Do not proceed to production until the preceding checks pass.
