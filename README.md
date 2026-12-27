# Enterprise Kubernetes GitOps

Repo 3 of the 2027 Project.

## Environments

- DEV: Kubernetes Deployment with RollingUpdate.
- QA: Kubernetes Deployment with RollingUpdate.
- PROD: Argo Rollouts release strategy with Canary traffic progression.
- PROD alternative: separate Blue-Green backend example, not active by
  default.

## Application contracts

Frontend:
- Container port: 8080
- Kubernetes Service port: 80
- HTTP health endpoint: /

Backend:
- Container port: 5000
- Kubernetes Service port: 5000
- Readiness: /health/ready
- Liveness: /health/live
- Database variables: DB_HOST, DB_PORT, DB_NAME, DB_USER, DB_PASSWORD

ECR repositories:
- 239568035114.dkr.ecr.ap-southeast-2.amazonaws.com/enterprise-three-tier/frontend
- 239568035114.dkr.ecr.ap-southeast-2.amazonaws.com/enterprise-three-tier/backend

## Secrets

External Secrets Operator supplies backend-database-secret in each
application namespace. The Kubernetes Secret must contain host, port,
database, username and password keys.

Never commit real credentials.

## Production rollout requirements

The production backend Canary uses stable and preview Services, ALB
traffic routing and Prometheus AnalysisTemplates. The frontend and
backend ingress resources use the enterprise-prod ALB group.

The AnalysisTemplates expect http_requests_total metrics. Confirm the
application instrumentation and Prometheus scrape configuration before
using automated analysis for a real production release.

## Network policies

Policies are managed through the enterprise-network-policies Argo CD
Application. The production policy allows ALB-originated traffic from
the VPC CIDR to frontend pods, frontend-to-backend traffic and backend
database access to the configured RDS subnet CIDRs.

Review the VPC CIDRs and RDS subnet CIDRs against Repo 2 before use.

## Deployment dependencies

Repo 2 must provide EKS, AWS Load Balancer Controller, Argo Rollouts,
External Secrets Operator, Prometheus and the gp3 StorageClass.

Replace the example ALB certificate ARN, ALB security group ID and
DNS hostname before deploying production ingress resources.

No AWS resources are created by this repository alone.
