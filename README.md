# CI/CD Pipeline with Jenkins & GitHub

This project demonstrates a CI/CD pipeline for a **Spring Boot Application** using Jenkins, GitHub, and Docker.

## Project Structure
- `spring-boot-app/` → Minimal Spring Boot REST API (`/hello`)
- `Dockerfile` → To build a Docker image of the app
- `Jenkinsfile` → Jenkins pipeline (build → dockerize → push → deploy)

## Steps to Run

### 1. Clone Repo
```bash
git clone https://github.com/sadhik2001/Sadhik---ci-cd-jenkins-springboot.git
cd ci-cd-jenkins-springboot
```

### 2. Build Spring Boot App
```bash
cd spring-boot-app
mvn clean package -DskipTests
```

### 3. Run Locally with Docker
```bash
docker build -t springboot-ci-cd .
docker run -p 8080:8080 springboot-ci-cd
```

Access app: [http://localhost:8080/hello](http://localhost:8080/hello)

## Jenkins Pipeline Setup
1. Install Jenkins + Docker on your server.
2. Configure Jenkins credentials (`dockerhub-credentials`).
3. Create a pipeline job and link to this repo.
4. Run the pipeline – it will checkout code, build JAR, dockerize, push image, and deploy.

## Tech Stack
- Java, Spring Boot
- Maven
- Docker
- Jenkins
- GitHub
- Docker Hub

## Output
- REST API: `/hello` → `"Hello from Spring Boot CI/CD Pipeline!"`
- Docker image pushed to Docker Hub.
- Automated deployment with Jenkins.
