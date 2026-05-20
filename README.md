<<<<<<< HEAD
# Much-To-Do Backend Application 🚀

A containerized, multi-replica Go microservice architecture deployed onto a localized Kubernetes engine using automation pipelines. This repository contains the configuration blueprints and deployment playbooks required to orchestrate the storage, caching, and routing planes securely.

---

## 🏛️ System Architecture

The application stack utilizes a modern cloud-native blueprint, running locally via Docker Desktop within a localized **Kind (Kubernetes in Docker)** cluster container envelope.

* **Traffic Routing Ingress Plane:** NGINX Ingress Controller mapping edge traffic directly onto internal workload clusters.
* **Compute API Microservice Tier:** Multi-replica scale deployment (2 Pods) executing the compiled Go binary.
* **Stateful Database Storage Tier:** MongoDB instance bound to persistent cluster resources utilizing strict administrative authentication access parameters.

---

## ⚙️ Configuration Matrix

Application and infrastructure contexts are strictly separated from data layout variables to align with 12-Factor App methodology:

| Component | Manifest Type | Resource Parameter Targets |
| :--- | :--- | :--- |
| **Namespace Scope** | `Namespace` | `muchtodo-apps`, `ingress-nginx` |
| **Backend Compute Config** | `ConfigMap` | `PORT: 8080`, `DB_NAME`, `MONGO_URI`, `ENABLE_CACHE` |
| **Database Encryption Keys** | `Secret` | `mongo-root-username`, `mongo-root-password` |
| **Persistent Data Volume** | `PersistentVolumeClaim` | Backed via local cluster default `StorageClass` maps |

---

## 🛠️ Infrastructure Lifecycle Automation

The deployment lifecycle is managed via automated scripting frameworks to guarantee a completely deterministic environment state:

### 1. Provision Cluster Platform
Spin up the Kind cluster instance with mapped ingress-ready nodes and port-forward configurations:
```bash
./kind.exe create cluster --config kind-config.yaml --name muchtodo-cluster
=======
# CONTAIN-ASSESSM1
>>>>>>> a120d601ea7102f484def403d50d7c7ec51bf08b
