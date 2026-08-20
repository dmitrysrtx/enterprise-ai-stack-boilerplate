# Enterprise Self-Hosted AI Platform & Autonomous Agent Stack

> **Production-grade, privacy-focused local AI infrastructure featuring Open WebUI, Hermes Autonomous Agent with Docker Socket access, Multi-LLM Gateway Routing, Jupyter Data Analysis Kernel, Local Whisper STT / TTS, Browserless RAG Scraper, and Complete Linux Host Controls.**

---

## 📸 Architecture & Platform Overview

```
                                  [ USER CLIENTS ]
                           (Browser / Mobile / Voice / VPN)
                                          │
                                          ▼
                                 [ Nginx Web Gateway ]
                                (Reverse Proxy / SSL)
                                          │
       ┌──────────────────────────────────┼──────────────────────────────────┐
       ▼                                  ▼                                  ▼
┌──────────────────┐            ┌──────────────────┐            ┌──────────────────┐
│ Open WebUI       │            │ Hermes Agent     │            │ FileBrowser      │
│ Workspace & Chat │            │ (Autonomous AI)  │            │ Data & File Manager│
└────────┬─────────┘            └────────┬─────────┘            └──────────────────┘
         │                               │
         │ (Mount /var/run/docker.sock)  │ (Docker Socket Inspection)
         ├───────────────────────────────┴──────────────────► [ Docker Daemon Host ]
         │                                                     (30+ Container Services)
         ├──────────────► [ Jupyter Kernel ]      (Python Execution & Data Plotting)
         ├──────────────► [ Browserless Chrome ] (Real-Time Web Scraping RAG)
         ├──────────────► [ Whisper STT & TTS ]  (Privacy Local Speech Engine)
         │
         ▼
┌──────────────────┐            ┌──────────────────┐
│ OmniRoute Router │ ─────────► │ Ollama Cluster   │
│ (LLM Multiplexer)│            │ (Local LLMs/SLMs)│
└──────────────────┘            └──────────────────┘
```

---

## 🚀 Key Features & Enterprise Capabilities

### 1. 🤖 Autonomous AI Agent (`hermes-agent` + `docker.sock`)
- Not just a passive chat model — **Hermes Agent** is connected directly to `/var/run/docker.sock`.
- Capable of running live system diagnostics (`health-check.sh`), inspecting container statuses across 30+ host services, analyzing logs, and running self-healing infrastructure scripts via natural language commands.

### 2. 💻 Integrated Open Terminal (Host Shell Control)
- Embedded web-based terminal built into Open WebUI, giving admins direct terminal control over the underlying Ubuntu host environment without SSH tab switching.

### 3. 📊 Interactive Python & Jupyter Kernel Integration
- Full execution kernel integrated into chat sessions. 
- Allows LLMs to execute Python code, process server-side data files (`/home/jovyan/work/host/`), generate charts/plots, and perform data engineering tasks inline.

### 4. 📚 Enterprise RAG & Knowledge Workspaces
- Vector database embedding pipeline supporting multi-format document ingest (PDFs, Markdown, CSV, codebases).
- Granular Workspaces and Knowledge Bases for context-aware model querying.

### 5. 🎙️ Privacy-First Voice Control (Whisper STT & Local TTS)
- Local Speech-to-Text via OpenAI Whisper container.
- Local Text-to-Speech via Silero TTS / Gemini Proxy for hands-free, low-latency voice interaction without leaking audio to third-party APIs.

### 6. 🌐 Real-Time Web RAG Scraper (Browserless Chrome)
- Headless Chromium worker integration enabling real-time web search, JavaScript rendering, and dynamic page scraping for LLM context enrichment.

### 7. 🔀 Multi-LLM Router & Gateway Proxy (OmniRoute)
- OpenAI-compatible proxy multiplexer serving local Ollama models (`llama3`, `qwen2.5`, `deepseek-r1`) alongside external API endpoints with automatic fallback and dynamic load balancing.

### 8. 🗂️ Full Stack Management & Web FileBrowser
- Integrated web file browser (`filebrowser`) for real-time configuration editing, log reviewing, and data management across the Docker Compose setup.

---

## 🔒 Security & Port Binding Matrix

| Service Container | Port Mapping | Binding Target | Security Status | Role / Capability |
| :--- | :--- | :--- | :--- | :--- |
| **Nginx Proxy Manager** | 80, 443 | `0.0.0.0` | 🌐 Public SSL | SSL termination, reverse proxy routing |
| **Open WebUI** | 3008 -> 8080 | `127.0.0.1` | 🔒 Private / Internal | Primary workspace, chat & terminal UI |
| **Hermes Agent** | 3009 -> 9119 | `0.0.0.0` | 🛠️ Auth Restricted | Autonomous agent REST API & dashboard |
| **OmniRoute Proxy** | 20128 | `127.0.0.1` | 🔒 Isolated | OpenAI-compatible gateway multiplexer |
| **Ollama LLM Engine** | 11434 | `127.0.0.1` | 🔒 Isolated | Local GGUF/vLLM inference server |
| **Browserless Chrome** | 3000 | `127.0.0.1` | 🔒 Isolated | Headless web scraper worker |
| **Jupyter Analytics** | 8888 | Container Only | 🔒 Internal Network | Data analysis & chart generation kernel |

---

## 🛠️ Stack Verification & Diagnostics

To verify the stack health across all microservices, run the included diagnostics script:

```bash
# Execute stack health checker
./scripts/health-check.sh
```

**Sample Diagnostic Output:**
```text
🔍 Running AI Infrastructure Diagnostics...
--------------------------------------------------
✅ Docker Daemon: RUNNING

📊 Active Containers Status:
NAMES                    IMAGE                                      STATUS
open-webui               ghcr.io/open-webui/open-webui:main         Up (healthy)
hermes-agent             hermes-agent:latest                        Up (healthy)
omniroute-gateway        ghcr.io/diegosouzapw/omniroute:latest      Up (healthy)
ollama                   ollama/ollama:latest                       Up (healthy)
browserless              browserless/chrome:latest                  Up (healthy)

🌐 Network Health Checks:
  - Open WebUI: ✅ OPERATIONAL (http://open-webui:8080/health)
  - Ollama API: ✅ OPERATIONAL (http://ollama:11434/api/version)
  - OmniRoute: ✅ OPERATIONAL (http://omniroute-gateway:20128)
  - Browserless: ✅ OPERATIONAL (http://browserless:3000/json)
--------------------------------------------------
🎉 Health check completed.
```

---

## 👨💻 Architect & Contact

- **Lead Systems Architect:** Dmitry Strizhak
- **Specialization:** High-Performance Local AI Infrastructure, Autonomous Agent Systems & DevOps Engineering
- **Contact & Business Inquiries:** [`tech1.ai.solutions@gmail.com`](mailto:tech1.ai.solutions@gmail.com)
