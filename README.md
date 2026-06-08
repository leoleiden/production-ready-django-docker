# 🐳 Production-Ready Django Dockerization

![Docker](https://img.shields.io/badge/Docker-Image_Hardening-2496ED?style=for-the-badge&logo=docker&logoColor=white)
![Python](https://img.shields.io/badge/Python-3.9+-3776AB?style=for-the-badge&logo=python&logoColor=white)
![Django](https://img.shields.io/badge/Django-Web_Framework-092E20?style=for-the-badge&logo=django&logoColor=white)
![Security](https://img.shields.io/badge/Security-Zero_Trust-red?style=for-the-badge&logo=security&logoColor=white)

**Architected and containerized by Leonid Lachmann**

This repository demonstrates the enterprise-grade containerization of a monolithic Django web application using best practices in Docker. The project is packaged into a lightweight, multi-stage Docker image, ensuring a reproducible, highly secure, and isolated environment ready for orchestration.

## ⚙️ DevOps Features & Image Hardening
* **Multi-stage Docker Build:** Separated the build environment (compiling dependencies into wheels) from the runtime environment to significantly reduce the final image size, **drastically minimizing the attack surface and mitigating potential CVE vulnerabilities.**
* **Observability Readiness:** Configured `ENV PYTHONUNBUFFERED=1` to ensure Python output is piped directly to stdout/stderr for **seamless integration with enterprise log aggregation stacks (e.g., ELK, Prometheus).**
* **Build-time Database Migrations:** Configured SQLite database migrations to execute during the image build phase via `RUN` instructions, ensuring the container is completely ready to serve traffic upon startup without runtime manual intervention.
* **Dynamic Base Images & Reproducibility:** Utilized `ARG` instructions to allow flexible Python versioning during the build process, maintaining strict control over environment parity across CI/CD pipelines.

## 📊 Proof of Execution

Successfully built and tested locally. The multi-stage build completes efficiently, and the container serves the Django application on the exposed port.

### Build Process & Container Execution
![Terminal Build](assets/terminal-build.png)

### Live Application
![App Browser](assets/app-browser.png)

## 🚀 Getting Started

### Prerequisites
* [Docker](https://docs.docker.com/get-docker/) installed on your machine.

### Run via Docker Hub
You can pull the pre-built image directly from my personal Docker Hub repository:

```bash
docker pull your_dockerhub_username/todoapp:1.0.0
docker run -p 8080:8080 your_dockerhub_username/todoapp:1.0.0
```

### Build Locally
To build the image locally from the source code:

```bash
# 1. Clone the repository
git clone https://github.com/leoleiden/production-ready-django-docker.git
cd production-ready-django-docker

# 2. Build the Docker image
docker build -t todoapp:1.0.0 .

# 3. Run the container
docker run -p 8080:8080 todoapp:1.0.0
```

### Accessing the Application
Once the container is running, open your web browser and navigate to:
* **Landing Page:** `http://localhost:8080/`
* **API Endpoint:** `http://localhost:8080/api/`

---
*A special thanks to Illia Losiev for his valuable support, guidance, and code reviews during the initial development of this infrastructure setup.*
