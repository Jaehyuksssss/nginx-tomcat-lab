# nginx-tomcat-lab

Nginx as a reverse proxy for two Tomcat instances on a single host.

## Architecture

```mermaid
flowchart TD
    Client --> Nginx["Nginx :18080"]
    Nginx -->|"/"| Static["Static files"]
    Nginx -->|"/api/"| WAS01["Tomcat 01 :28080"]
    Nginx -->|"/api/"| WAS02["Tomcat 02 :28081"]
```

## Environment

- Ubuntu 22.04 LTS (x86_64)
- OpenJDK 17 (planned)
- Nginx
- Apache Tomcat
- Offline installation without root privileges

## Directory Layout

```text
~/won-lab/
├── mw/
│   ├── java/
│   ├── nginx/
│   └── tomcat/
│       ├── engine/
│       └── instances/
│           ├── was01/
│           └── was02/
├── app/
├── logs/
├── scripts/
└── backup/
```
