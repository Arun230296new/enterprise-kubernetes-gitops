# Production Release Strategies

## Canary — Primary production strategy

Argo Rollouts is the intended production deployment controller.

Planned promotion stages:

1. Deploy the candidate release.
2. Send a controlled percentage of traffic to the candidate.
3. Observe application health and monitoring metrics.
4. Increase traffic gradually.
5. Complete promotion if checks pass.
6. Abort and restore the stable release if checks fail.

Example traffic progression:

- 25%
- 50%
- 100%

Important:
The current PROD Rollout manifest defines setWeight steps but does not yet configure an actual traffic-routing provider.

Real traffic-weighted Canary requires:
- Stable and canary Services
- A supported traffic-routing integration
- Traffic-routing controller/plugin configuration
- Ingress or load-balancer integration
- Analysis and rollback configuration

Do not treat setWeight alone as proof of weighted ALB traffic shifting.

## Blue-Green — Alternative strategy

Blue-Green maintains two application versions:

- Blue: current stable release
- Green: candidate release

Procedure:

1. Keep Blue serving production traffic.
2. Deploy Green separately.
3. Verify Green readiness and health.
4. Run smoke and integration tests against Green.
5. Switch production traffic to Green.
6. Monitor the new release.
7. Switch traffic back to Blue if a critical issue occurs.

The traffic switch must be implemented through a configured routing integration.
A second Deployment by itself does not provide a production traffic switch.

## Release approval

Production promotion requires:
- Successful QA verification
- Image vulnerability review
- Healthy readiness checks
- No critical application errors
- Database compatibility confirmation
- Monitoring availability
