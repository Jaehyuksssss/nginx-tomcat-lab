# Nginx & Tomcat Lab

Target architecture for an offline installation on a single Ubuntu 22.04 host without sudo.

```mermaid
flowchart LR
  subgraph Host["Ubuntu 22.04 · x86_64"]
    C["Local client"] --> N["Nginx :18080"]
    N -->|"/"| F["Static files · app/ffw"]
    N -->|"/api/"| A["Tomcat was01 :28080"]
    N -->|"/api/"| B["Tomcat was02 :28081"]
  end
```

Nginx serves static files and balances API requests across two Tomcat instances. Each runs in its own JVM with a separate `CATALINA_BASE` and a shared `CATALINA_HOME`.

[Architecture & deployment](docs/architecture.md) · [Runbook](docs/runbook.md)
