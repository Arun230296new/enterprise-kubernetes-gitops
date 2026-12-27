# Production release strategies

## Active production strategy: Canary

The production backend uses Argo Rollouts Canary with AWS ALB traffic
routing. Traffic is shifted through 20%, 50%, and 100% steps. Prometheus
AnalysisTemplates evaluate the application error rate between steps.
Failed analysis aborts the rollout and preserves the stable ReplicaSet.

The production frontend and backend use separate stable/canary Services.
The ALB Ingress resources use the same enterprise-prod ALB group.

## Alternative: Blue-Green

backend-bluegreen.yaml and bluegreen-services.yaml provide a separate
backend Blue-Green example. It is deliberately excluded from the active
production Kustomize resources. Do not activate it alongside the Canary
backend without planning the ingress and service cutover.

Automatic promotion is disabled. Review the preview version before
promoting it.

## Required platform dependencies

- Argo Rollouts controller and CRDs installed in the cluster.
- AWS Load Balancer Controller installed and configured for ALB.
- ALB traffic-routing support compatible with the installed Argo Rollouts.
- Prometheus available at the AnalysisTemplate address.
- Prometheus must scrape http_requests_total with namespace and status
  labels. The application must actually expose this metric.
- External Secrets Operator must create backend-database-secret.
- The ALB certificate ARN, security group ID and DNS host must be
  replaced with the real infrastructure values before deployment.

The manifests do not install controllers or create AWS resources.
