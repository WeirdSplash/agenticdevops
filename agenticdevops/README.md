# Agentic DevOps Challenge - Simulacro

Este es un proyecto simulado con defectos intencionales en:

1. **CI Pipeline** (.github/workflows/ci.yaml)
   - Missing npm install step
   - Wrong artifact path
   - Syntax issues in Docker build

2. **React Application** (src/)
   - Linting errors
   - Code style issues

3. **Kubernetes Manifests** (k8s/)
   - StatefulSet configuration issues
   - Service port mapping problems
   - Ingress configuration errors
   - Resource limits too high
   - Image pull policy issues

4. **Terraform Configuration** (terraform/)
   - Missing VPC/networking setup
   - Security group misconfiguration
   - Task definition incomplete
   - No load balancer setup
   - Missing environment variables

## Your Challenge

1. Fix the CI/CD pipeline
2. Deploy to local Kubernetes
3. Deploy to AWS
4. Document all fixes using AI tools

Use AI tools (Cursor, Copilot, etc) as your primary engineer!
