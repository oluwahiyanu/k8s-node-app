# K8s Node.js App

A Node.js application deployed to Kubernetes with a full CI/CD pipeline.

## Stack
- Node.js + Express
- Docker
- Kubernetes (Minikube / AKS)
- GitHub Actions

## Architecture
GitHub Push → GitHub Actions → Docker Build → Health Check → Kubernetes Deployment
                                                                        |
                                                              2 Replicas Running
                                                              Liveness Probe (/health)
                                                              Readiness Probe (/health)

## Running Locally
```bash
npm install
node app.js
```

## Docker
```bash
docker build -t azuretest:latest .
docker run -p 3000:3000 azuretest:latest
```

## Kubernetes
```bash
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml
kubectl get pods
minikube service node-app-service
```

## CI/CD
Every push to main triggers GitHub Actions to:
1. Build the Docker image
2. Run a health check smoke test
3. Confirm Kubernetes manifests are present
