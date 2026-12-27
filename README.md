# Enterprise Kubernetes GitOps

Repo 3 of the 2027 Project.

## Environments

- DEV: Frontend and backend Kubernetes Deployments using RollingUpdate.
- QA: Frontend and backend Kubernetes Deployments using RollingUpdate.
- PROD: Frontend and backend Argo Rollouts Canary deployments.
- PROD alternative: Separate backend Blue-Green example, excluded from
  active production resources.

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

## Production release

Frontend and backend use separate Canary Rollouts, stable/canary
Services and ALB Ingress resources.

Both Ingress resources share the enterprise-prod ALB group. The backend
/api path is assigned a higher listener-rule priority than the frontend
catch-all / path.

Prometheus AnalysisTemplates check Pod restart activity using
kube-state-metrics. This is not application HTTP error-rate monitoring.
The application currently does not expose http_requests_total.

## Network policies

DEV, QA and PROD policies are managed through the
enterprise-network-policies Argo CD Application.

The production policy permits:
- ALB traffic from the Repo 2 VPC CIDR 10.0.0.0/16.
- Frontend-to-backend traffic on TCP 5000.
- Backend database access to RDS subnet CIDRs 10.0.21.0/24
  and 10.0.22.0/24.
- DNS traffic to kube-system.

Review these CIDRs against Repo 2 before deployment.

## Deployment dependencies

Repo 2 must provide EKS, AWS Load Balancer Controller, Argo Rollouts,
External Secrets Operator, Prometheus, kube-state-metrics and the gp3
StorageClass.

Replace the example ALB certificate ARN, ALB security group ID and
DNS hostname before deploying production ingress resources.

No AWS resources are created by this repository alone.
