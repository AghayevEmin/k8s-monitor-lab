# Kubernetes Hybrid Monitoring Lab

This project demonstrates how to monitor a **physical Linux host** using a **containerized Prometheus** stack running inside a Kind cluster.

## 🏗 Architecture
- **Host:** Pop!_OS running `node_exporter` natively.
- **Cluster:** Kind (Kubernetes in Docker).
- **Bridge:** Uses a custom `ServiceMonitor` and Docker Gateway IP to route metrics from Host -> Container.

## 🛠 Tech Stack
- Kubernetes (Kind)
- Helm (kube-prometheus-stack)
- Prometheus Operator
- Grafana

## 🚀 How to Run
1. Install prerequisites: `docker`, `kind`, `helm`, `kubectl`.
2. Run the auto-setup script:
   ```bash
   ./quickstart.sh