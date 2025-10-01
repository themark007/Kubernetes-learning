# 🚀 Installing Kubernetes with Kind (Kubernetes in Docker)

There are multiple ways to set up Kubernetes:

1. **Kind** (Kubernetes in Docker)  
2. **Kubeadm** (for multiple nodes)  
3. **Minikube** (single-node, easy to use)  

In this guide, we’ll set up **Kind**.

---

## 🐳 Step 1: Install Docker
Make sure Docker is installed on your system.  
👉 [Docker Installation Guide](https://docs.docker.com/get-docker/)

---

## ⚙️ Step 2: Install Kind
Run the provided script:

```bash
sh install.sh
```
🛠️ Step 3: Create Kind Cluster
First, create a configuration file named kind-cluster.yml with the following content:
```
kind: Cluster
apiVersion: kind.x-k8s.io/v1alpha4
nodes:
  - role: control-plane
    image: kindest/node:v1.33.1
  - role: worker
    image: kindest/node:v1.33.1
  - role: worker
    image: kindest/node:v1.33.1
  - role: worker
    image: kindest/node:v1.33.1

```

Now, create the cluster with:
```
kind create cluster --config kind-cluster.yml --name mark-cluster

```
🔍 Step 4: Verify the Cluster
Check if the nodes are running:

```
kubectl get nodes
View cluster info:
kubectl cluster-info
```
