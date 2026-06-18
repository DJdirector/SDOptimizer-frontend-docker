# SDOptimizer Frontend - Docker Implementation

This repository provides a production-ready, highly optimized Docker implementation for the **SDOptimizer Frontend**.

The original project—developed by **[natandreli](https://github.com/natandreli)** (Natalia Andrea García Ríos)—is a modern React web interface that allows users to upload, validate, and manage Vensim `.mdl` models, bridging System Dynamics simulation with Reinforcement Learning optimization workflows.

For full details about the application, features, and usage, please check out the upstream repository:
**[natandreli/SDOptimizer-frontend](https://github.com/natandreli/SDOptimizer-frontend)**

## 🛠️ How to Run

### 1. Prerequisites
Make sure you have [Docker](https://docs.docker.com/get-docker/) installed on your system.

### 2. Build the Image
Clone this repository, navigate to the root directory, and build the Docker image.
The `VITE_API_URL` build argument tells the frontend where the backend API is running — adjust it to match your deployment:
```bash
docker build --build-arg VITE_API_URL=http://localhost:8000 -t sdoptimizer-frontend .
```

### 3. Run the Container

Start the container and map it to port 80:
```bash
docker run -d -p 80:80 --name sdoptimizer-ui sdoptimizer-frontend
```
The application will be available at http://localhost. Make sure the SDOptimizer Backend is also running and reachable at the URL you provided during the build step.

## 👥 Original Authors & Credits

This is a containerized distribution of the frontend created by:

    Natalia Andrea García Ríos ([@natandreli](https://github.com/natandreli))

Note: This repository only maintains the container deployment configuration. All application credit belongs to the original author.
