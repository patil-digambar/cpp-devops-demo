# 🚀 C++ DevOps CI/CD Demo Project

This project demonstrates a **modern DevOps CI/CD workflow for a C++ application** using **CMake**, **Docker**, **Google Test**, **Minikube**, **Kubernetes**, and **Helm**. The workflow simulates a real-world end-to-end deployment pipeline.

---

## 📘 Project Overview

A simple **“Hello, World!”** C++ application to demonstrate:

- Local build and test with **CMake** + **GTest**
- Containerization using **Docker**
- Deployment on **Kubernetes (Minikube)**
- Deployment management using **Helm**
- Optional publishing to **GitHub Container Registry (GHCR)**

---

## 🧰 Technologies Used

| Tool | Purpose |
|------|---------|
| **CMake** | Build system for C++ |
| **GoogleTest** | Unit testing framework |
| **Docker** | Containerization |
| **GitHub Packages / GHCR** | Image registry |
| **Kubernetes (Minikube)** | Local Kubernetes cluster |
| **Helm** | Kubernetes package manager |

---

## 🪜 Step-by-Step Workflow

### Step 1 — Create C++ Project
**What we did:**
- Created `main.cpp` with a simple “Hello, World!”
- Added `CMakeLists.txt` for build automation
- Added a `tests/` folder for Google Test

**Why:**  
- To have a minimal, reproducible project structure suitable for CI/CD

---

### Step 2 — Build the Application Locally
```bash
mkdir build && cd build
cmake ..
make
./app
```

**Why:**  
- Verify that the code compiles and runs correctly before containerization
- Detect missing dependencies early

---

### Step 3 — Containerize with Docker
**Dockerfile Example:**
```dockerfile
FROM ubuntu:22.04
RUN apt-get update && apt-get install -y g++ cmake
WORKDIR /app
COPY . .
RUN cmake . && make
CMD ["bash", "-c", "./app; sleep infinity"]
```

**Commands:**
```bash
docker build -t cpp-devops-demo:local .
docker run --rm cpp-devops-demo:local
```

**Why:**  
- Containers ensure consistent behavior across all environments  
- Encapsulates all dependencies and runtime requirements

---

### Step 4 — Start Minikube
```bash
minikube start
```

**Why:**  
- Provides a local Kubernetes cluster for testing deployments  
- Simulates a production-like environment

---

### Step 5 — Build Docker Image Inside Minikube
```bash
eval $(minikube docker-env)
docker build -t cpp-devops-demo:latest .
```

**Why:**  
- Minikube uses its own Docker daemon  
- Allows Kubernetes to access the local image without pushing it to a remote registry

---

### Step 6 — Deploy Using Helm
```bash
helm create cpp-devops-chart
helm upgrade --install cpp-devops-demo ./cpp-devops-chart --values ./cpp-devops-chart/values.yaml
```

**Why:**  
- Helm simplifies deployment management  
- Automatically handles Kubernetes YAML templates, upgrades, and rollbacks

---

### Step 7 — Verify Deployment
```bash
kubectl get pods
kubectl logs <pod-name>
```

**Expected Output:**  
```
Hello, World!
```

**Why:**  
- Confirms that the application is running correctly inside Kubernetes

---

### Step 8 — Keep Container Running
- Already handled by `sleep infinity` in Dockerfile:
```dockerfile
CMD ["bash", "-c", "./app; sleep infinity"]
```

**Why:**  
- Prevents CrashLoopBackOff in Kubernetes when the program exits immediately  
- Allows you to exec into the pod for debugging

---

### Step 9 — Optional: Push Docker Image to GitHub Container Registry
```bash
docker tag cpp-devops-demo:local ghcr.io/patil-digambar/cpp-devops-demo:latest
docker login ghcr.io -u patil-digambar
docker push ghcr.io/patil-digambar/cpp-devops-demo:latest
```

**Why:**  
- Provides a remote, versioned image storage  
- Enables automated deployments in CI/CD pipelines

---

## 📦 Project Structure

```
cpp-devops-demo/
├── main.cpp               # Sample C++ application
├── CMakeLists.txt         # Build configuration
├── Dockerfile             # Docker build instructions
├── chart/                 # Helm deployment chart
│   ├── templates/
│   │   ├── deployment.yaml
│   │   ├── service.yaml
│   └── values.yaml
├── tests/                 # Google Test unit tests
└── build/                 # Local build artifacts
```

---

## 💡 Why Use Helm?

| Reason | Explanation |
|--------|-------------|
| **Simplicity** | One command replaces multiple kubectl apply steps |
| **Versioning** | Helm tracks deployment versions and supports rollbacks |
| **Reusability** | Deploy the same chart across multiple environments (dev/test/prod) |

---

## 🔮 Future Enhancements

- Integrate **Google Test** with CI
- Add **GitHub Actions** for fully automated build → test → deploy
- Extend app to a **REST API** (using `cpp-httplib` or `crow`)
- Add monitoring/logging with **Prometheus/Grafana**

---

## 👤 Author

**Digambar Patil**  
📧 Email: [digambarjpatil143@gmail.com](mailto:digambarjpatil143@gmail.com)  
💼 Embedded Software Engineer | DevOps & Systems Programming Enthusiast  

---

## 🪪 License

MIT License — free to use, modify, and distribute
