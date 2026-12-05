# System Architecture & Network Topology (`eu-west-2` London)

```text
+-----------------------------------------------------------------------------------+
|                        AWS VPC (eu-west-2 London Region)                          |
|  Security Group: Inbound TCP 443 (HTTPS/TLS 1.3 via Reverse Proxy), TCP 22 (SSH)  |
|                                                                                   |
|  +-----------------------------------------------------------------------------+  |
|  |                 AWS EC2 Instance (t3.medium | Ubuntu 22.04 LTS)             |  |
|  |                                                                             |  |
|  |   +---------------------------------------------------------------------+   |  |
|  |   |                Docker Bridge Network (eramba-internal)              |   |  |
|  |   |                                                                     |   |  |
|  |   |  +-------------------------+       +-----------------------------+  |   |  |
|  |   |  | Web & App Container     |       | In-Memory Cache Container   |  |   |  |
|  |   |  | ghcr.io/eramba/eramba   | <---> | redis:7.2-alpine            |  |   |  |
|  |   |  | PHP 8.2 / Apache / UI   |       | Session & Queue Broker      |  |   |  |
|  |   |  +------------+------------+       +-----------------------------+  |   |  |
|  |   |               |                                                     |   |  |
|  |   |               v (TCP 3306 Internal Bridge Only)                     |   |  |
|  |   |  +-------------------------+       +-----------------------------+  |   |  |
|  |   |  | Relational DB Container |       | Background Cron Worker      |  |   |  |
|  |   |  | mysql:8.0.36            | <---> | ghcr.io/eramba/eramba       |  |   |  |
|  |   |  | InnoDB CCF & Risk Store |       | Daily Audits & KRI Alerts   |  |   |  |
|  |   |  +------------+------------+       +-----------------------------+  |   |  |
|  |   |               |                                                     |   |  |
|  |   |               v                                                     |   |  |
|  |   |  +---------------------------------------------------------------+  |   |  |
|  |   |  | Persistent Encrypted EBS Volumes (/var/lib/mysql, /files)     |  |   |  |
|  |   |  +---------------------------------------------------------------+  |   |  |
|  |   +---------------------------------------------------------------------+   |  |
|  +-----------------------------------------------------------------------------+  |
+-----------------------------------------------------------------------------------+
```

## Key Security & Architectural Controls
1. **UK Data Residency (`eu-west-2`):** All EBS volumes and database snapshots remain pinned within the AWS London region to satisfy UK GDPR Article 32 and SME client data residency obligations.
2. **Loopback Ingress & TLS 1.3 Termination:** The `eramba` web container binds strictly to `127.0.0.1:8080:80`, preventing unencrypted HTTP exposure and requiring all external traffic to traverse TLS 1.3 termination on TCP `443`.
3. **Internal Bridge Segmentation:** `mysql:8.0.36` and `redis:7.2-alpine` attach exclusively to the private `eramba-internal` bridge network with zero host port mappings.
