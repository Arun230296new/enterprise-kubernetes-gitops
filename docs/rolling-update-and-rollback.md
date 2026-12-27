# Rolling Update and Rollback

## DEV and QA

DEV and QA use Kubernetes Deployments with the RollingUpdate strategy.

The deployment gradually replaces old Pods with new Pods.

Readiness and liveness probes are used to monitor application health.

## Check deployment status

Use kubectl when deployment is authorized:

    kubectl get deployments -n dev
    kubectl get pods -n dev
    kubectl rollout status deployment/<deployment-name> -n dev

## Rollback a Deployment

    kubectl rollout history deployment/<deployment-name> -n dev
    kubectl rollout undo deployment/<deployment-name> -n dev
    kubectl rollout status deployment/<deployment-name> -n dev

For QA, replace the namespace with qa.

## Rollback considerations

Before rollback:
- Identify the failed image version.
- Check application logs and events.
- Confirm database compatibility.
- Check whether database migrations are reversible.

A Kubernetes rollback does not automatically reverse database schema changes.

## Production

PROD uses Argo Rollouts.

Check rollout status:

    kubectl argo rollouts get rollout <rollout-name> -n prod

Abort an unhealthy rollout:

    kubectl argo rollouts abort <rollout-name> -n prod

Return to a previously approved application image by updating the GitOps image tag and synchronizing Argo CD.

Always investigate the failure before retrying promotion.
