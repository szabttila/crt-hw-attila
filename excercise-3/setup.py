#!/usr/bin/env python3
import glob
import os
import platform
import shutil
import subprocess
import sys

def run(cmd, env=None):
    subprocess.run(cmd, shell=True, check=True, env=env)

def check_tools():
    missing = [t for t in ["docker", "minikube", "kubectl"] if not shutil.which(t)]
    if missing:
        for tool in missing:
            print(f"Missing required tool: {tool}", file=sys.stderr)
        raise SystemExit(1)

def start_minikube():
    result = subprocess.run(
        "minikube status --format='{{.Host}}'",
        shell=True, capture_output=True, text=True
    )
    if "Running" not in result.stdout:
        run("minikube start")

def enable_registry():
    run("minikube addons enable registry")

def get_minikube_env():
    result = subprocess.run(
        "minikube docker-env --shell bash",
        shell=True, capture_output=True, text=True, check=True
    )
    env = os.environ.copy()
    for line in result.stdout.splitlines():
        if line.startswith("export "):
            key, _, val = line[7:].partition("=")
            env[key.strip()] = val.strip().strip('"')
    return env

def find_binary():
    machine = platform.machine().lower()
    arch = "arm64" if machine in ("arm64", "aarch64") else "amd64"
    suffix = f"linux_{arch}"
    matches = glob.glob(f"*_{suffix}")
    if not matches:
        print(f"No *_{suffix} binary found in current directory", file=sys.stderr)
        raise SystemExit(1)
    if len(matches) > 1:
        print(f"Multiple binaries found: {matches}", file=sys.stderr)
        raise SystemExit(1)
    return matches[0]

def build_and_push():
    env = get_minikube_env()
    binary = find_binary()
    run(f"docker build --build-arg BINARY={binary} -t localhost:5000/hello-world:1.0 .", env=env)
    run("docker push localhost:5000/hello-world:1.0", env=env)

def deploy():
    run("kubectl apply -f k8s/")
    run("kubectl rollout restart deployment/hello-world")
    run("kubectl rollout status deployment/hello-world --timeout=90s")

def expose():
    print("Service available at http://localhost:8080/hello-world — press Ctrl+C to stop.")
    try:
        run("kubectl port-forward service/hello-world 8080:80")
    except KeyboardInterrupt:
        pass

if __name__ == "__main__":
    check_tools()
    start_minikube()
    enable_registry()
    build_and_push()
    deploy()
    expose()
