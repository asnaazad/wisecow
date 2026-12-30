
# Wisecow - DevOps Practical Assessment

This project is developed as part of the AccuKnox DevOps Trainee Practical Assessment. It includes containerization, Kubernetes deployment, CI/CD automation, TLS configuration and monitoring scripts.

## Technologies Used

- Docker
- Kubernetes (Minikube)
- GitHub Actions
- GitHub Container Registry (GHCR)
- NGINX Ingress
- OpenSSL
- Bash

## Docker

Build and run the application:

```bash
docker build -t wisecow:v1 .
docker run -d --name wisecow -p 4499:4499 wisecow:v1
```

Access the application at `http://localhost:4499`.

## Kubernetes Deployment

```bash
minikube start --driver=docker
minikube image load wisecow:v1
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml
kubectl get pods,svc
```

The application is deployed with two replicas and exposed using a ClusterIP Service.

## CI/CD Pipeline

GitHub Actions is configured to automatically build and push Docker images to GitHub Container Registry. A self-hosted Windows runner handles continuous deployment to the local Minikube cluster.

## TLS Implementation

Secure HTTPS communication is configured using NGINX Ingress and a self-signed TLS certificate.

After creating the Kubernetes TLS Secret:

```bash
minikube addons enable ingress
kubectl apply -f k8s/ingress.yaml
kubectl port-forward -n ingress-nginx svc/ingress-nginx-controller 8443:443
```

Access the application at `https://localhost:8443`.

## Monitoring Scripts

### System Health Monitoring

Monitors CPU usage, memory usage, disk space and process count. Displays alerts when the predefined thresholds are exceeded.

```bash
bash scripts/system-health.sh
```

### Application Health Checker

Checks HTTP status codes and reports whether the application is UP or DOWN.

```bash
bash scripts/app-health.sh https://localhost:8443 /c/Users/asnaa/wisecow-tls/tls.crt
```

## Author

Asna Azad

## Acknowledgement

Original application: [Wisecow](https://github.com/nyrahul/wisecow)
