
# Fullstack Blogging App Deployment on AWS (EC2 + RDS + ALB + Docker + ECR)

## 📌 Project Overview

This project demonstrates **end-to-end deployment of a containerized Spring Boot full-stack blogging application on AWS** using best-practice cloud and DevOps principles.

The application is:

* Dockerized
* Image pushed to **Amazon ECR**
* Deployed on **EC2**
* Connected to **RDS MySQL**
* Exposed via **Application Load Balancer**
* Secured using **private subnets and a bastion host**

---

## 🏗️ Architecture Overview

### High-Level Design

* **VPC** with public and private subnets
* **Application & Database** hosted in **private subnets**
* **Bastion Host** in public subnet for secure SSH access
* **Application Load Balancer (ALB)** for external traffic
* **Dockerized Spring Boot App** running on EC2
* **Amazon RDS (MySQL)** for persistent database
* **Amazon ECR** for Docker image storage

```
Internet
   |
Application Load Balancer (Public Subnet)
   |
EC2 App Server (Private Subnet)
   |
RDS MySQL (Private Subnet)

SSH Access → Bastion Host → EC2 / RDS
```

---

## 🔐 Security Design

* EC2 and RDS are **NOT publicly accessible**
* SSH access allowed **only via Bastion Host**
* Security Groups restrict:

  * ALB → EC2 (HTTP)
  * EC2 → RDS (MySQL 3306)
* Database access allowed only from application EC2

---

## ⚙️ Tech Stack

### Application

* **Java 17**
* **Spring Boot**
* **Spring Security**
* **Thymeleaf**
* **MySQL**

### DevOps / Cloud

* **Docker**
* **Amazon ECR**
* **Amazon EC2**
* **Amazon RDS (MySQL)**
* **Application Load Balancer**
* **AWS VPC**
* **Terraform (Infrastructure as Code)**
* **Jenkins (CI/CD pipeline)**

---

## 🚀 Deployment Workflow

### 1️⃣ Application Containerization

* Created Dockerfile for Spring Boot application
* Built Docker image locally
* Tagged and pushed image to **Amazon ECR**

```bash
docker build -t blogging-app .
docker tag blogging-app:latest <ECR_URI>
docker push <ECR_URI>
```

---

### 2️⃣ Infrastructure Provisioning (Terraform)

* VPC, subnets, IGW, route tables
* EC2 instances (App + Bastion)
* RDS MySQL
* ALB and Target Groups
* Security Groups

```bash
terraform init
terraform apply
```

---

### 3️⃣ Application Deployment

* Pulled Docker image from ECR on EC2
* Ran container with environment variables for DB connectivity
* Verified application health via ALB DNS

---

## 🌐 Application Access

* Application is accessed **only via Application Load Balancer**
* Direct access to EC2 or RDS is blocked
* SSH access allowed **only through Bastion Host**

---

## 📁 Repository Structure

```
.
├── Terraform/
│   ├── vpc.tf
│   ├── ec2-app.tf
│   ├── rds.tf
│   ├── alb.tf
│   ├── security-groups.tf
│   ├── variables.tf
│   └── outputs.tf
│
├── app/
│   ├── Dockerfile
│   ├── Jenkinsfile
│   ├── pom.xml
│   └── src/
│
├── docker/
│   └── docker-compose.yaml
│
└── README.md
```

---

## 🧠 Key Learnings

* Secure cloud architecture using private subnets
* Docker image lifecycle with Amazon ECR
* ALB-based traffic routing
* Bastion host access model
* Terraform for reproducible infrastructure
* Real-world DevOps deployment workflow

---

## 📌 Future Enhancements

* Auto Scaling Group for EC2
* HTTPS using ACM
* Terraform remote backend (S3 + DynamoDB)
* CI/CD automation using Jenkins or GitHub Actions
* Monitoring with CloudWatch

---

## 👤 Author

**Ayush Srivastava**
Cloud / DevOps Engineer
AWS | Docker | Terraform | Kubernetes


