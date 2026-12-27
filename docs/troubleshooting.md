# Kubernetes GitOps Troubleshooting

## Argo CD application is OutOfSync

Check:
- Git repository URL
- Target branch
- Application path
- Manifest syntax
- Live cluster differences

## Pod is ImagePullBackOff

Check:
- ECR repository name
- Image tag
- EKS node IAM permissions
- Network connectivity to ECR

## Pod is CrashLoopBackOff

Check:
- Container logs
- Environment variables
- Secret availability
- Application startup command
- Database connection

## Backend readiness probe fails

Check:
- /health/ready endpoint
- DB_HOST and DB_PORT
- Database name and credentials
- RDS security group
- Network connectivity from EKS

## ExternalSecret is not ready

Check:
- ClusterSecretStore status
- AWS IAM role and trust relationship
- Service account identity
- AWS Secrets Manager path
- Secret property names

## NetworkPolicy blocks traffic

Check:
- Pod labels and selectors
- Ingress controller source
- DNS egress on UDP/TCP 53
- Backend ingress on TCP 5000
- Required RDS egress on TCP 3306

Do not disable all NetworkPolicies as a permanent fix.

## Production rollout fails

Check:
- Rollout status
- Candidate Pod health
- Application logs
- Analysis results
- Traffic-routing integration

Abort an unhealthy rollout and restore the approved stable version.
