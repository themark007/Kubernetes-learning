# 🚀 Kubernetes Workloads Guide (Deployment, ReplicaSet & DaemonSet)

This folder contains three Kubernetes manifests:  
- `deployment.yml`  
- `replicaset.yml`  
- `daemonset.yml`  

Each file defines different types of Kubernetes controllers. Below is an explanation of their components and usage.  

---

## 📌 1. Deployment (`deployment.yml`)

### ✅ Purpose
- Ensures the desired number of Pods are running  
- Provides **rolling updates** and **rollback** features  
- Used for stateless applications like Nginx, APIs, etc.  

### 🔍 Key Components
- **kind: Deployment** → Defines this resource as a Deployment  
- **apiVersion: apps/v1** → Uses the stable apps API group  
- **metadata** → Contains the name (`nginx-deployment`) and namespace (`nginx`)  
- **spec.replicas** → Number of Pod replicas to run (e.g., 2)  
- **spec.selector.matchLabels** → Ensures Deployment manages Pods with label `app: nginx`  
- **spec.template** → Blueprint for Pods created by the Deployment  
  - **metadata.labels** → Pod labels must match selector  
  - **spec.containers** → Defines container image (`nginx:latest`) and exposed port (80)  

### ▶️ Commands
```bash
kubectl apply -f deployment.yml
kubectl get deployments -n nginx
kubectl get pods -n nginx
```

## 📌 2. ReplicaSet (`replicaset.yml`)

### ✅ Purpose
- Ensures a fixed number of Pods are always running  
- Unlike Deployments, **does not support rolling updates**  
- Mostly used **internally by Deployments**  

### 🔍 Key Components
- **kind: ReplicaSet** → Defines this resource as a ReplicaSet  
- **apiVersion: apps/v1** → Uses the apps API group  
- **metadata** → Contains the name (`nginx-replicaset`) and namespace (`nginx`)  
- **spec.replicas** → Desired number of Pod replicas (e.g., `2`)  
- **spec.selector.matchLabels** → Ensures ReplicaSet manages Pods with label `app: nginx`  
- **spec.template** → Pod definition for the replicas  
  - **metadata.labels** → Must match selector  
  - **spec.containers** → Defines container image (`nginx:latest`) and port (`80`)  

### ▶️ Commands
```bash
# Apply ReplicaSet
kubectl apply -f replicaset.yml

# View ReplicaSets
kubectl get rs -n nginx

# View Pods created by ReplicaSet
kubectl get pods -n nginx
```
## 📌 3. DaemonSet (`daemonset.yml`)

### ✅ Purpose
- Ensures **one Pod runs on every node** in the cluster  
- Commonly used for cluster-wide services like:  
  - Monitoring agents  
  - Log collectors  
  - Networking tools  

---

### 🔍 Key Components
- **kind: DaemonSet** → Defines this resource as a DaemonSet  
- **apiVersion: apps/v1** → Uses the apps API group  
- **metadata** → Contains the name (`nginx-daemonsets`) and namespace (`nginx`)  
- **spec.selector.matchLabels** → Ensures DaemonSet manages Pods with label `app: nginx`  
- **spec.template** → Pod definition  
  - **metadata.labels** → Must match selector  
  - **spec.containers** → Defines container image (`nginx:latest`) and port (`80`)  

---

### ▶️ Commands
```bash
# Apply DaemonSet
kubectl apply -f daemonset.yml

# View DaemonSets
kubectl get ds -n nginx

# View Pods (each node will have one Pod)
kubectl get pods -n nginx -o wide
```

🔎 Summary
Resource	Purpose	Rolling Updates	Typical Use Case
Deployment	Manages scalable apps	✅ Yes	Web servers, APIs
ReplicaSet	Maintains fixed number of Pods	❌ No	Used internally by Deployments
DaemonSet	Runs a Pod on every node	❌ No	Monitoring, logging, networking agents

## 🔎 Summary

| Resource      | Purpose                         | Rolling Updates | Typical Use Case                  |
|---------------|---------------------------------|-----------------|-----------------------------------|
| **Deployment** | Manages scalable apps           | ✅ Yes          | Web servers, APIs                 |
| **ReplicaSet** | Maintains fixed number of Pods  | ❌ No           | Used internally by Deployments    |
| **DaemonSet**  | Runs a Pod on every node        | ❌ No           | Monitoring, logging, networking   |
