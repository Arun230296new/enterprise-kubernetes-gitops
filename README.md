# Enterprise Kubernetes GitOps

Part of the 2027 Project — Enterprise Three-Tier AWS DevOps Platform.

## Application

Enterprise Task Manager:
- React + Vite frontend
- Node.js + Express backend
- Amazon RDS MySQL database

## Environments

| Environment | Namespace | Deployment strategy |
|---|---|---|
| DEV | dev | Kubernetes Rolling Update |
| QA | qa | Rolling Update and Blue-Green testing |
| PROD | prod | Argo Rollouts Canary |

## Architecture

1. Repo 1 contains application source code.
2. CI builds and scans frontend and backend container images.
3. Images are pushed to Amazon ECR.
4. Repo 3 stores Kubernetes deployment configuration.
5. Argo CD synchronizes Git configuration to Amazon EKS.
6. External Secrets Operator retrieves database credentials from AWS Secrets Manager.
7. Backend connects to Amazon RDS MySQL through private networking.

## Repository structure

- applications/ — Kubernetes base manifests and environment overlays
- argocd/ — AppProject, Applications and ApplicationSet
- bootstrap/ — Argo CD root application
- environments/ — namespace resource quotas and limits
- helm/ — frontend, backend and optional MySQL charts
- policies/ — Kubernetes NetworkPolicies
- docs/ — architecture and operational procedures

## Related repositories

Application source:
https://github.com/Arun230296new/enterprise-three-tier-app

AWS infrastructure:
https://github.com/Arun230296new/enterprise-aws-infrastructure

GitOps:
https://github.com/Arun230296new/enterprise-kubernetes-gitops

## Important

The Kubernetes manifests and Helm charts are configuration definitions.
They do not create AWS infrastructure.

Before deployment, verify:
- EKS cluster and node group availability
- ECR image tags exist
- Argo CD repository access
- External Secrets IAM permissions and secret paths
- RDS connectivity and security groups
- Ingress controller and DNS/TLS configuration
- NetworkPolicy selectors and required ingress/egress rules

Production database: Amazon RDS MySQL.
The in-cluster MySQL chart is optional for non-production testing only.
