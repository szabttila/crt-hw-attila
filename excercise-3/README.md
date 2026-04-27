# Exercise 3 — Hello World on Minikube

Deploys a Go REST service to a local Minikube cluster and exposes it on `localhost:8080`.

## Prerequisites

| Tool | Install |
|---|---|
| Docker | https://docs.docker.com/get-docker |
| Minikube | https://minikube.sigs.k8s.io/docs/start |
| kubectl | https://kubernetes.io/docs/tasks/tools |

- **Minikube version:** Tested on v1.38.1. v1.35.0 has a broken `kube-registry-proxy` image digest and is not supported. 

> If using Docker Desktop use WSL for every command

## Usage

Place the appropriate `rest_1.0_linux_*` binary in the `excercise-3/` directory (alongside `setup.py`), then run:

```bash
python3 setup.py
```

The script will:
1. Verify required tools are installed
2. Start Minikube if not already running
3. Enable the local registry addon
4. Build and push the Docker image to the local registry
5. Deploy the service to the cluster
6. Forward `localhost:8080` to the running pod

**IMPORTANT:** Minikube is using an addon for registry. On first run `connection refused` may happen on registry push; start `python3 setup.py` again after a few seconds — this is a known race condition which resolves itself within a minute.

Once running, the endpoint is available at:

```bash
curl http://localhost:8080/hello-world
# {"message":"Hello World"}
```

Press `Ctrl+C` to stop the port-forward. The service remains deployed in the cluster.

To stop the service entirely:

```bash
kubectl delete -f k8s/
```

## Binary selection


The OS is always `linux` as containers run on the Linux kernel regardless of the host OS. The `darwin` and `windows` binaries are for running the server natively outside of Kubernetes.

To check your architecture:

```bash
uname -m
```

## Re-deploying

Re-run `python3 setup.py` at any time. Minikube and existing deployments are reused; the image is rebuilt and pushed on every run.

## Project structure

```
excercise-3/
├── rest_1.0_linux_*      # Binary to deploy (place here before running)
├── Dockerfile             # Container image using the Linux binary
├── setup.py               # One-command setup and deploy
├── k8s/
│   └── hello-world.yaml   # Deployment and Service
└── README.md
```
