#!/bin/bash
# Step 1, on the VM, once. Platform only: docker, k3s, Istio, Prometheus.
set -e
sudo apt-get update && sudo apt-get install -y docker.io
curl -sfL https://get.k3s.io | sh -
mkdir -p ~/.kube
sudo cp /etc/rancher/k3s/k3s.yaml ~/.kube/config
sudo chown "$USER" ~/.kube/config
kubectl get nodes
curl -L https://istio.io/downloadIstio | ISTIO_VERSION=1.23.0 sh -
export PATH="$PWD/istio-1.23.0/bin:$PATH"
istioctl install --set profile=minimal -y
kubectl apply -f istio-1.23.0/samples/addons/prometheus.yaml
kubectl -n istio-system get pods
echo "OK step 1: k3s, Istio, Prometheus. Next: ./scripts/2-build.sh"
