#!/bin/bash

# 1. Create the Cluster with the special networking config
echo "🔥 Creating Cluster..."
kind create cluster --config kind-config.yaml --name monitor-lab

# 2. Add Helm Repos
echo "📦 Adding Helm Repos..."
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo update

# 3. Install the Stack
echo "🚀 Installing Prometheus Stack..."
helm install my-stack prometheus-community/kube-prometheus-stack -n monitoring --create-namespace

# 4. Get the Gateway IP (The magic step)
GATEWAY_IP=$(docker network inspect kind | grep Gateway | awk '{print $2}' | tr -d '",')
echo "🌉 Gateway IP found: $GATEWAY_IP"

# 5. Patch the ServiceMonitor YAML with the real IP
# (This trick replaces the IP in your yaml automatically)
sed "s/ip: [0-9]\+\.[0-9]\+\.[0-9]\+\.[0-9]\+/ip: $GATEWAY_IP/g" monitor-lab-host.yaml | kubectl apply -f -

echo "✅ Done! Access Grafana with:"
echo "   kubectl port-forward svc/my-stack-grafana 3000:80 -n monitoring"