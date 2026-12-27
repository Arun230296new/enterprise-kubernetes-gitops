# Production release strategies

## Active production strategy: Canary

Both production applications use independent Argo Rollouts Canary
resources.

Frontend:
- Rollout: frontend
- Stable Service: frontend-stable
- Canary Service: frontend-canary
- Ingress: enterprise-prod-frontend-ingress
- Container port: 8080
- Service port: 80

Backend:
- Rollout: backend
- Stable Service: backend-active
- Canary Service: backend-preview
- Ingress: enterprise-prod-backend-ingress
- Container port and Service port: 5000

Both applications use controlled traffic progression:
1. Shift 20% to the canary.
2. Pause for two minutes.
3. Run the Prometheus restart analysis.
4. Shift 50% to the canary.
5. Pause for five minutes.
6. Run the analysis again.
7. Shift 100% after successful analysis.

The backend Ingress has the lower ALB group order so the /api rule
is evaluated before the frontend catch-all / rule.

## Analysis behavior

The AnalysisTemplates query kube-state-metrics through Prometheus.
They check whether the matching application Pods have restarted during
the recent five-minute observation window.

This is a Kubernetes workload-health check, not an HTTP 5xx error-rate
measurement. The application in Repo 1 does not currently expose the
http_requests_total metric. Do not describe this analysis as application
error-rate monitoring.

Repo 2 enables kube-state-metrics in its Prometheus stack. Confirm that
Prometheus is scraping kube-state-metrics before relying on automated
analysis in a live cluster.

## Alternative: Blue-Green

backend-bluegreen.yaml and bluegreen-services.yaml provide a separate
backend Blue-Green example. It is deliberately excluded from the active
production Kustomize resources.

Automatic promotion is disabled. Review the preview version before
promoting it.

Do not activate the Blue-Green backend alongside the active Canary
backend without planning the ingress and service cutover.

## Required platform dependencies

- Argo Rollouts controller and CRDs installed in the cluster.
- AWS Load Balancer Controller installed and configured for ALB.
- ALB traffic-routing support compatible with the installed Argo Rollouts.
- Prometheus available at the AnalysisTemplate address.
- kube-state-metrics scraped by Prometheus.
- External Secrets Operator must create backend-database-secret.
- The ALB certificate ARN, security group ID and DNS host must be
  replaced with the real infrastructure values.

The manifests do not install controllers or create AWS resources.
