# 🏗️ Architecture & VPS Deployment Deep-Dive

This document provides a detailed breakdown of how the **Enterprise Self-Hosted AI Infrastructure** is structured, isolated, secured, and deployed across remote Cloud VPS (Hetzner, DigitalOcean, AWS, Linode) or local hardware nodes (secondary laptops, home servers).

---

## 1. Network Topology & Microservices Stack

```
                     Public Internet / Corporate Subnet
                                     │
                     ┌───────────────┴───────────────┐
                     │     Host Network Adapter      │
                     └───────────────┬───────────────┘
                                     │
                           [ UFW Firewall Rules ]
                       ALLOW : 80, 443 (HTTP/S Proxy)
                       ALLOW : 22 (SSH Access)
                       ALLOW : 51820 (WireGuard VPN)
                       DENY  : All internal backend ports
                                     │
                     ┌───────────────┴───────────────┐
                     │   Docker Gateway Network      │
                     │   "ai-infrastructure-net"     │
                     └───────────────┬───────────────┘
                                     │
  ┌────────────────────────┬─────────┴──────────────┬────────────────────────┐
  ▼                        ▼                        ▼                        ▼
Nginx Gateway           Open WebUI               Hermes Agent             Ollama Engine
(SSL & Proxy)           (Workspace & Shell)      (Docker Socket Access)   (Local LLM Inference)
```

---

## 2. Component Architecture Matrix

| Layer | Microservice | Description & Role |
| :--- | :--- | :--- |
| **Gateway** | Nginx Proxy Manager | SSL termination, Let's Encrypt certificates, domain routing |
| **DNS Resolver** | DNSmasq | Internal wildcard domain resolution (`*.ai.local`) |
| **Workspace UI** | Open WebUI | Multi-user chat canvas, RAG workspaces, embedded Open Terminal |
| **Autonomous AI** | Hermes Agent | Container health management, shell command execution via `/var/run/docker.sock` |
| **LLM Gateway** | OmniRoute Proxy | OpenAI-compatible gateway multiplexer with dynamic model fallbacks |
| **LLM Inference** | Ollama Engine | High-speed local model inference (`llama3`, `qwen2.5`, `deepseek-r1`) |
| **Analytics Engine** | Jupyter Analytics | Python data analysis kernel (`/home/jovyan/work`) & chart rendering |
| **Voice Engine** | Whisper STT | Local speech-to-text inference for hands-free interaction |
| **Scraper Worker** | Browserless Chrome | Dynamic headless web scraping worker for real-time web RAG |
| **File Management** | FileBrowser | Web-based file manager for stack configuration and dataset browsing |
| **Maintenance** | Watchtower | Automated daily container updates and stale image pruning at 04:00 AM |

---

## 3. Remote VPS & Laptop Deployment Guide

Whether deploying to a cloud VPS ($20–40/month Hetzner/DigitalOcean instance) or a local laptop node:

### 1. Initial Host Setup
Run the automated host preparation script as root/sudo:
```bash
sudo ./scripts/setup-host.sh
```
*Disables systemd-resolved port 53 conflicts, sets up UFW firewall rules, and creates storage directories.*

### 2. Environment Configuration
Copy the template and set custom secrets:
```bash
cp .env.example .env
nano .env
```

### 3. Launch Docker Compose Stack
```bash
docker compose up -d
```

### 4. Verify Stack Health
```bash
./scripts/health-check.sh
```

---

## 4. Security Enforcements & Data Sovereignty

1. **Zero Raw Port Exposure:** Services are bound strictly to `127.0.0.1` or internal Docker networks. They are **never** directly exposed to external public IPs.
2. **Reverse Proxy Enforced:** All web traffic passes through Nginx Proxy Manager, enforcing TLS 1.3 encryption and domain access control.
3. **Socket Security:** The Docker socket (`/var/run/docker.sock`) is mounted in read-only (`:ro`) mode where appropriate to allow container status auditing while preventing unauthorized host modification.
