# ☁️ AWS + Terraform Cloud Engineering Marathon

### 30 Hands-On AWS Infrastructure Labs | Infrastructure as Code | Serverless | Event-Driven Architecture

<p align="left">
  <img src="https://img.shields.io/badge/AWS-Cloud%20Computing-orange?logo=amazonaws" alt="AWS"/>
  <img src="https://img.shields.io/badge/Terraform-Infrastructure%20as%20Code-7B42BC?logo=terraform" alt="Terraform"/>
  <img src="https://img.shields.io/badge/Python-Automation-3776AB?logo=python&logoColor=white" alt="Python"/>
  <img src="https://img.shields.io/badge/LocalStack-Local%20AWS%20Testing-00A86B" alt="LocalStack"/>
  <img src="https://img.shields.io/badge/Docker-Containerization-2496ED?logo=docker" alt="Docker"/>
  <img src="https://img.shields.io/badge/Completed%20Labs-30-success" alt="30 Labs"/>
</p>

A practical cloud engineering portfolio documenting 30 progressive AWS infrastructure labs built using **Terraform (HCL)**, AWS services, Python, Docker, and LocalStack.

This repository demonstrates hands-on experience designing, provisioning, testing, and managing cloud infrastructure through Infrastructure as Code.

The learning journey progresses from foundational AWS services to advanced networking, security, serverless computing, messaging, event-driven architectures, real-time streaming, and integrated cloud application workflows.

The projects emphasize practical AWS architecture concepts, infrastructure automation, service integration, security, scalability, and resource lifecycle management.

**Engineering workflow:**

`Design → Provision → Test → Validate → Troubleshoot → Destroy`

---

# 📌 Project Overview

| Category | Details |
|---|---|
| Project | AWS + Terraform Cloud Engineering Marathon |
| Completed Labs | 30 |
| Cloud Platform | Amazon Web Services |
| Infrastructure as Code | Terraform / HCL |
| Programming Language | Python |
| Local AWS Environment | LocalStack |
| Containerization | Docker |
| Automation | Terraform CLI, AWS CLI |
| Version Control | Git & GitHub |
| Primary Focus | Cloud Engineering, DevOps & AWS Architecture |
| Repository Status | 30 Labs Completed |

## 🎯 Project Objectives

- Develop practical AWS infrastructure engineering skills.
- Build and manage cloud infrastructure using Terraform.
- Understand AWS networking, security, compute, and storage.
- Implement serverless application architectures.
- Build event-driven and asynchronous processing systems.
- Integrate AWS services into complete application workflows.
- Apply IAM least-privilege security principles.
- Understand infrastructure dependencies and Terraform state.
- Implement real-time streaming and managed data delivery.
- Practice infrastructure testing using LocalStack and Docker.
- Develop Python-based serverless integrations using Boto3.
- Understand cloud architecture trade-offs and service responsibilities.
- Build a demonstrable technical portfolio aligned with AWS Solutions Architect Associate learning objectives.

---

# 🚀 30-Day AWS Architecture Roadmap

The 30 labs are organized into nine technical phases, progressing from AWS fundamentals to integrated serverless and event-driven architectures.

## Phase 1 — Storage, Content Delivery & Serverless Foundations

**Days 1–6**

| Day | Project | AWS Services / Concepts | Lab |
|---|---|---|---|
| 01 | Private S3 Bucket | S3, IAM, Bucket Policies | [Day 1](./Day1-ThePrivateS3Bucket/) |
| 02 | CloudFront Content Delivery | CloudFront, S3, Origin Access Control | [Day 2](./Day2-CloudFront/) |
| 03 | Serverless Lambda API | Lambda, API Gateway | [Day 3](./Day3-LambdaAPI/) |
| 04 | SNS Alerts & Notifications | SNS, Event Notifications | [Day 4](./Day4-SNSAlerts/) |
| 05 | Full-Stack Convergence | AWS Service Integration | [Day 5](./Day5-FullStackConvergence/) |
| 06 | DynamoDB Atomic State | DynamoDB, Atomic Counters | [Day 6](./Day6-DynamoDBState/) |

**Key Learning Outcomes**

- Secure object storage and bucket policies.
- CloudFront distributions and origin security.
- Serverless API development.
- Event-driven notifications.
- AWS service integration.
- DynamoDB operations and atomic state management.

## Phase 2 — Terraform Automation, Monitoring & Identity

**Days 7–10**

| Day | Project | AWS Services / Concepts | Lab |
|---|---|---|---|
| 07 | Terraform Variables & Automation | Terraform Variables, Inputs | [Day 7](./Day7-VariablesAutomation/) |
| 08 | CloudWatch Alarms | CloudWatch, Monitoring | [Day 8](./Day8-CloudWatchAlarms/) |
| 09 | Secrets Management | SSM Parameter Store, KMS | [Day 9](./Day9-SecretsManagement/) |
| 10 | IAM Cross-Account Access | IAM Roles, AWS STS, AssumeRole | [Day 10](./Day10-IAMCrossAccount/) |

**Key Learning Outcomes**

- Reusable Terraform configurations.
- Infrastructure parameterization.
- Cloud monitoring and alerting.
- Secure secrets management.
- Encryption using AWS KMS.
- Cross-account IAM access.
- Role assumption using AWS STS.

## Phase 3 — Databases, Caching, Global DNS & Edge Security

**Days 11–14**

| Day | Project | AWS Services / Concepts | Lab |
|---|---|---|---|
| 11 | RDS PostgreSQL | RDS, PostgreSQL | [Day 11](./Day11-RDSPostgres/) |
| 12 | ElastiCache Redis | ElastiCache, Redis | [Day 12](./Day12-ElasticCacheRedis/) |
| 13 | Global Route 53 | Route 53, DNS, Routing | [Day 13](./Day13-GlobalRoute53/) |
| 14 | Edge Security with WAF | AWS WAFv2, CloudFront | [Day 14](./Day14-EdgeSecurityWAF/) |

**Key Learning Outcomes**

- Managed relational databases.
- In-memory caching.
- DNS management and routing.
- Global and multi-region architecture concepts.
- Web application firewall protection.
- Edge security and traffic filtering.

## Phase 4 — Compute, Containers & Messaging

**Days 15–18**

| Day | Project | AWS Services / Concepts | Lab |
|---|---|---|---|
| 15 | EC2 Auto Scaling | EC2, Auto Scaling, ALB | [Day 15](./Day15-AutoScalingEC2/) |
| 16 | ECS Fargate | ECS, Fargate, Containers | [Day 16](./Day16-ECSFargate/) |
| 17 | SQS Dead-Letter Queue | SQS, DLQ, Message Processing | [Day 17](./Day17-SQSDeadLetterQueue/) |
| 18 | SNS Message Filtering | SNS, Subscription Filters | [Day 18](./Day18-SNSMessageFiltering/) |

**Key Learning Outcomes**

- Elastic compute infrastructure.
- Auto Scaling and load balancing.
- Container orchestration.
- Serverless container deployment.
- Asynchronous messaging.
- Dead-letter queues.
- Message filtering and distribution.

## Phase 5 — Compliance, Advanced Networking & Private DNS

**Days 19–22**

| Day | Project | AWS Services / Concepts | Lab |
|---|---|---|---|
| 19 | S3 Replication & Compliance | S3 CRR, Object Lock | [Day 19](./Day19-S3ReplicationCompliance/) |
| 20 | Transit Gateway & VPC Peering | Transit Gateway, VPC Peering | [Day 20](./Day20-TransitGatewayPeering/) |
| 21 | VPC Endpoints & PrivateLink | VPC Endpoints, PrivateLink | [Day 21](./Day21-VPCEndpointsPrivateLink/) |
| 22 | Route 53 Private DNS | Private Hosted Zones, Private DNS | [Day 22](./Day22-Route53PrivateDNS/) |

**Key Learning Outcomes**

- Cross-region data replication.
- S3 retention and compliance concepts.
- Multi-VPC connectivity.
- Transit Gateway architecture.
- Private connectivity to AWS services.
- Internal DNS resolution.
- Network isolation and security.

## Phase 6 — Event-Driven Orchestration & Real-Time Streaming

**Days 23–27**

| Day | Project | AWS Services / Concepts | Lab |
|---|---|---|---|
| 23 | Step Functions | Workflow Orchestration | [Day 23](./Day23-StepFunctions/) |
| 24 | EventBridge Routing | Custom Event Buses, Event Rules | [Day 24](./Day24-EventBridgeRouting/) |
| 25 | DynamoDB Streams | Change Data Capture (CDC) | [Day 25](./Day25-DynamoDBStreams/) |
| 26 | API Gateway to SQS Proxy | API Gateway, SQS, VTL | [Day 26](./Day26-APIGatewaySQSProxy/) |
| 27 | Kinesis Data Streams | Real-Time Data Streaming | [Day 27](./Day27-KinesisDataStreams/) |

**Key Learning Outcomes**

- Serverless workflow orchestration.
- Event-driven application architecture.
- Custom event routing.
- Database change data capture.
- API-to-message-queue integration.
- Request transformation using Velocity Template Language.
- Real-time data streaming.
- Event-based data processing.

### LocalStack Integration

The later labs incorporate LocalStack and Docker for local AWS service emulation.

This enables controlled infrastructure experimentation, repeatable testing, and reduced dependency on paid AWS environments.

## Phase 7 — Scheduled Automation & Event-Driven Execution

**Day 28**

| Day | Project | AWS Services / Concepts | Lab |
|---|---|---|---|
| 28 | EventBridge Scheduler | Scheduled Automation, EventBridge | [Day 28](./Day28-EventBridgeScheduler/) |

**Key Learning Outcomes**

- Time-based event execution.
- Scheduled cloud automation.
- Event-driven infrastructure workflows.
- Terraform-managed scheduling resources.

## Phase 8 — Managed Data Delivery & Data Lake Architecture

**Day 29**

| Day | Project | AWS Services / Concepts | Lab |
|---|---|---|---|
| 29 | Kinesis Data Firehose | Firehose, S3, IAM | [Day 29](./Day29-KinesisDataFirehose/) |

### Day 29 — Kinesis Data Firehose to Amazon S3

This project introduces managed streaming data delivery using Amazon Kinesis Data Firehose and Terraform.

The infrastructure provisions an S3 destination and configures Firehose to deliver streaming data into S3 through an IAM execution role.

**Key Infrastructure Components**

- Amazon S3 destination bucket.
- IAM service role trusted by `firehose.amazonaws.com`.
- IAM permissions for S3 delivery.
- Kinesis Data Firehose delivery stream.
- Extended S3 destination configuration.
- Date-based S3 object prefixes.
- Dedicated error-output prefix.
- Configurable delivery buffering.
- Terraform outputs for infrastructure resources.

**Data Organization**

The S3 destination uses time-based prefixes to organize delivered data:

```text
clickstream/
└── year=YYYY/
    └── month=MM/
        └── day=DD/
```

Failed delivery records use a separate error prefix.

**Terraform Configuration Highlights**

- AWS provider configuration.
- LocalStack-compatible service endpoints.
- IAM trust relationship and access policies.
- Terraform resource dependencies.
- Extended S3 delivery configuration.
- Buffering size of 1 MB.
- Buffering interval of 60 seconds.
- Terraform output values.

**Architecture Overview**

```text
Streaming Data
      |
      v
Kinesis Data Firehose
      |
      v
IAM Execution Role
      |
      v
Amazon S3 Bucket
      |
  +---+---+
  |       |
  v       v
Data    Errors
Prefix  Prefix
  |
  v
Date-Based Organization
```

**Key Learning Outcomes**

- Difference between Kinesis Data Streams and Kinesis Data Firehose.
- Managed streaming data delivery.
- IAM service roles and permissions.
- S3 data lake fundamentals.
- Time-based data organization.
- Error-output handling.
- Terraform and LocalStack integration.

## Phase 9 — Capstone Event-Driven Architecture & Serverless Integration

**Day 30**

| Day | Project | AWS Services / Concepts | Lab |
|---|---|---|---|
| 30 | Capstone Event-Driven Order Processing Pipeline | API Gateway, Lambda, EventBridge, Step Functions, DynamoDB, S3, IAM | [Day 30](./Day30-CapstoneEventDrivenPipeline/) |

### Day 30 — Event-Driven Order Processing Pipeline

<details>
<summary><strong>Project overview</strong></summary>

Day 30 brings together multiple AWS services into an integrated serverless application architecture.

The project implements an order-processing workflow that receives orders through an API, publishes events to EventBridge, orchestrates processing through Step Functions, and stores order information in DynamoDB and JSON receipts in Amazon S3.

The infrastructure is provisioned using Terraform, while Python Lambda functions handle application logic and AWS service integration.

</details>

### Architecture Diagram

```mermaid
flowchart TD
    A["Client Application"] --> B["API Gateway REST API"]
    B --> C["Ingestion Lambda - Python"]
    C --> D["EventBridge Custom Event Bus"]
    D --> E["EventBridge Rule"]
    E --> F["Step Functions State Machine"]
    F --> G["Fulfillment Lambda - Python"]
    G --> H[("DynamoDB Orders Table")]
    G --> I[("Amazon S3 Receipt Storage")]

    style A fill:#E8F1FF,stroke:#3478C8,color:#111
    style B fill:#E8F1FF,stroke:#3478C8,color:#111
    style C fill:#FFF2D9,stroke:#D69A22,color:#111
    style D fill:#E8F1FF,stroke:#3478C8,color:#111
    style E fill:#E8F1FF,stroke:#3478C8,color:#111
    style F fill:#E8F1FF,stroke:#3478C8,color:#111
    style G fill:#FFF2D9,stroke:#D69A22,color:#111
    style H fill:#E7F6EB,stroke:#35945A,color:#111
    style I fill:#E7F6EB,stroke:#35945A,color:#111
```

### Architecture Components

| Component | Responsibility |
|---|---|
| API Gateway | Exposes the REST API endpoint for order submission. |
| Ingestion Lambda | Receives incoming order requests and publishes events. |
| EventBridge | Provides event routing through a custom event bus and configured rules. |
| Step Functions | Orchestrates the fulfillment workflow. |
| Fulfillment Lambda | Executes order-processing application logic. |
| DynamoDB | Stores order records. |
| Amazon S3 | Stores JSON order receipts. |
| IAM | Controls permissions between AWS services. |
| Terraform | Provisions and manages the infrastructure. |

### Order Processing Workflow

1. **Order Submission:** A client sends an HTTP POST request to the API Gateway `/orders` endpoint.
2. **Request Ingestion:** The ingestion Lambda receives the request and extracts the order information.
3. **Event Publishing:** The Lambda publishes an order-created event to the custom EventBridge event bus.
4. **Event Routing:** An EventBridge rule matches the configured event pattern.
5. **Workflow Orchestration:** The matching event starts the Step Functions state machine.
6. **Order Fulfillment:** Step Functions invokes the fulfillment Lambda.
7. **Data Persistence:** The fulfillment function writes the order information to DynamoDB.
8. **Receipt Storage:** A JSON receipt is generated and stored in Amazon S3.

### Python Application Components

The project contains two Python Lambda functions:

| File | Responsibility |
|---|---|
| `ingest.py` | Receives API requests and publishes OrderCreated events to EventBridge. |
| `fulfill.py` | Processes orders, writes records to DynamoDB, and stores JSON receipts in S3. |

### Terraform Infrastructure

The infrastructure includes:

- AWS provider configuration.
- LocalStack-compatible service endpoints.
- API Gateway REST API and resources.
- Python 3.12 Lambda functions.
- Lambda deployment packages.
- EventBridge custom event bus.
- EventBridge routing rules.
- Step Functions state machine.
- IAM execution roles and policies.
- DynamoDB orders table with on-demand billing.
- S3 receipt storage bucket.
- API Gateway deployment and stage configuration.
- Lambda invocation permissions.

### Key Engineering Concepts

**1. Service Decoupling**

API ingestion and order fulfillment are separated through EventBridge rather than being implemented as one synchronous application operation.

**2. Workflow Orchestration**

Step Functions provides a managed workflow layer for coordinating the fulfillment process.

**3. Managed Data Persistence**

DynamoDB and S3 provide separate storage responsibilities for structured order records and JSON receipts.

**4. Infrastructure as Code**

Terraform manages the infrastructure resources, configuration, and service relationships.

**5. Least-Privilege Security**

IAM roles and policies define the permissions required for individual service integrations.

### AWS Solutions Architect Associate Concepts Demonstrated

This capstone connects several important AWS architecture concepts:

| Architecture Concept | Implementation |
|---|---|
| Decoupling | EventBridge |
| Managed serverless compute | AWS Lambda |
| Workflow orchestration | Step Functions |
| API integration | API Gateway |
| NoSQL database | DynamoDB |
| Object storage | Amazon S3 |
| Service permissions | IAM |
| Infrastructure automation | Terraform |
| Event-driven integration | EventBridge rules |

**Important architectural consideration:** Event-driven processing introduces asynchronous execution and potential duplicate delivery. In a production design, idempotency, retry policies, failure handling, monitoring, and recovery procedures must be explicitly implemented and tested.

This lab demonstrates the foundational integration pattern; it should not automatically be considered a production-ready order-processing system.

---

# 🏗️ Architecture & Engineering Principles

The projects collectively explore important cloud architecture principles.

| Principle | Practical Application |
|---|---|
| Scalability | EC2 Auto Scaling, serverless services |
| High Availability | Load balancing and multi-AZ concepts |
| Security | IAM, KMS, WAF, private networking |
| Decoupling | SNS, SQS, EventBridge |
| Managed Services | Lambda, RDS, DynamoDB, Fargate |
| Data Persistence | S3, RDS, DynamoDB |
| Monitoring | CloudWatch |
| Automation | Terraform |
| Event Processing | EventBridge, Lambda, Step Functions |
| Data Delivery | Kinesis Data Firehose |

These are architectural learning areas, not claims that every lab implements a production-grade solution for each principle.

---

# 🛠️ Technology Stack

## Infrastructure as Code

- Terraform
- HashiCorp Configuration Language (HCL)
- Terraform Variables and Outputs
- Resource Dependencies
- Terraform State Management
- AWS Provider
- Infrastructure Provisioning and Destruction

## Programming & Development

- Python
- Boto3
- JSON
- AWS Lambda
- AWS CLI
- PowerShell
- Git

## AWS Services

| Category | Services |
|---|---|
| Storage | Amazon S3 |
| Content Delivery | Amazon CloudFront |
| Compute | Amazon EC2, Auto Scaling |
| Serverless | AWS Lambda |
| API Management | Amazon API Gateway |
| Databases | Amazon RDS, DynamoDB |
| Caching | Amazon ElastiCache, Redis |
| Networking | VPC, Transit Gateway, VPC Peering |
| DNS | Amazon Route 53 |
| Security | IAM, KMS, AWS WAF |
| Monitoring | Amazon CloudWatch |
| Messaging | Amazon SNS, Amazon SQS |
| Containers | Amazon ECS, AWS Fargate |
| Orchestration | AWS Step Functions |
| Event-Driven Architecture | Amazon EventBridge |
| Streaming | Kinesis Data Streams, DynamoDB Streams |
| Managed Data Delivery | Kinesis Data Firehose |

## Development Environment

- Docker
- LocalStack
- Terraform CLI
- AWS CLI
- Git & GitHub
- Python

---

# 🔐 Security & Infrastructure Management

Security and resource lifecycle management are important throughout the project.

The labs cover:

- IAM least-privilege principles.
- Private S3 bucket configurations.
- Encryption using AWS KMS.
- Secure parameter and secrets management.
- Cross-account IAM role assumption.
- VPC isolation and private endpoints.
- Web application firewall protection.
- S3 replication and Object Lock concepts.
- IAM service roles for AWS integrations.
- Terraform-managed infrastructure lifecycle.

**Security considerations:**

- Never commit AWS credentials, access keys, or sensitive secrets.
- Use IAM roles and temporary credentials where possible.
- Review permissions before provisioning resources.
- Keep sensitive Terraform variable files out of version control.
- Review resource costs before deploying services to actual AWS accounts.
- Destroy temporary resources when testing is complete.

---

# 🧪 Testing & Validation Approach

The repository uses Terraform and local AWS emulation to practice infrastructure provisioning and service integration.

The general validation workflow includes:

| Stage | Purpose |
|---|---|
| Terraform Init | Initialize the Terraform working directory and providers. |
| Terraform Validate | Check Terraform configuration syntax and consistency. |
| Terraform Plan | Review proposed infrastructure changes. |
| Terraform Apply | Provision the configured infrastructure. |
| Functional Testing | Test the expected AWS service behavior. |
| Terraform Destroy | Remove lab infrastructure when no longer required. |

### LocalStack Testing

LocalStack and Docker provide an environment for testing supported AWS service integrations locally.

This is particularly useful for the later event-driven and streaming labs.

**Important:** LocalStack compatibility does not guarantee identical behavior to AWS. Production deployment requires separate validation using real AWS services, including IAM permissions, service limits, regional availability, quotas, networking, and pricing.

---

# 📂 Repository Structure

```text
aws-terraform-cloud-labs/
│
├── Day1-ThePrivateS3Bucket/
├── Day2-CloudFront/
├── Day3-LambdaAPI/
├── Day4-SNSAlerts/
├── Day5-FullStackConvergence/
├── Day6-DynamoDBState/
├── Day7-VariablesAutomation/
├── Day8-CloudWatchAlarms/
├── Day9-SecretsManagement/
├── Day10-IAMCrossAccount/
│
├── Day11-RDSPostgres/
├── Day12-ElasticCacheRedis/
├── Day13-GlobalRoute53/
├── Day14-EdgeSecurityWAF/
├── Day15-AutoScalingEC2/
├── Day16-ECSFargate/
├── Day17-SQSDeadLetterQueue/
├── Day18-SNSMessageFiltering/
├── Day19-S3ReplicationCompliance/
├── Day20-TransitGatewayPeering/
│
├── Day21-VPCEndpointsPrivateLink/
├── Day22-Route53PrivateDNS/
├── Day23-StepFunctions/
├── Day24-EventBridgeRouting/
├── Day25-DynamoDBStreams/
├── Day26-APIGatewaySQSProxy/
├── Day27-KinesisDataStreams/
├── Day28-EventBridgeScheduler/
├── Day29-KinesisDataFirehose/
├── Day30-CapstoneEventDrivenPipeline/
│
├── .gitignore
└── README.md
```

Each daily folder contains the corresponding lab implementation and documentation.

Refer to the individual lab README files for specific configuration, deployment, testing, and cleanup instructions.

---

# ⚙️ Getting Started

## Prerequisites

Install the following tools:

| Tool | Purpose |
|---|---|
| Git | Repository management |
| Terraform | Infrastructure provisioning |
| Docker | Container management |
| LocalStack | Local AWS service emulation |
| AWS CLI | AWS command-line interaction |
| Python | Lambda application development |
| Code Editor | Terraform and Python development |

## Clone the Repository

```bash
git clone https://github.com/MuhammadJamal553/aws-terraform-cloud-labs.git

cd aws-terraform-cloud-labs
```

## Navigate to an Individual Lab

For example, Day 30:

```bash
cd Day30-CapstoneEventDrivenPipeline
```

## Initialize Terraform

```bash
terraform init
```

## Validate Configuration

```bash
terraform validate
```

## Review Infrastructure Changes

```bash
terraform plan
```

## Provision Infrastructure

```bash
terraform apply
```

Review the execution plan and confirm before provisioning resources.

## Destroy Infrastructure

```bash
terraform destroy
```

**Note:** The exact commands, environment variables, endpoint configuration, and testing procedures may differ between labs. Always follow the instructions in the individual project README.

---

# 🎓 AWS Solutions Architect Associate Learning Alignment

This repository provides practical exposure to several domains relevant to the AWS Certified Solutions Architect – Associate (SAA-C03) certification.

| SAA-C03 Domain | Relevant Lab Areas |
|---|---|
| Design Secure Architectures | IAM, KMS, WAF, S3 security, VPC Endpoints |
| Design Resilient Architectures | Auto Scaling, S3 Replication, SQS DLQ, Step Functions |
| Design High-Performing Architectures | CloudFront, ElastiCache, DynamoDB, Kinesis |
| Design Cost-Optimized Architectures | Serverless services, managed services, Terraform lifecycle management |

**Certification note:** These labs complement SAA-C03 preparation by providing practical implementation experience. They do not replace the need to study the complete exam objectives, service limitations, architectural trade-offs, and scenario-based decision-making.

---

# 📈 Project Completion

| Phase | Focus | Days | Status |
|---|---|---:|---|
| Phase 1 | Storage, CDN & Serverless | 1–6 | Completed |
| Phase 2 | Terraform, Monitoring & IAM | 7–10 | Completed |
| Phase 3 | Databases, DNS & Security | 11–14 | Completed |
| Phase 4 | Compute, Containers & Messaging | 15–18 | Completed |
| Phase 5 | Compliance & Advanced Networking | 19–22 | Completed |
| Phase 6 | Event-Driven Architecture & Streaming | 23–27 | Completed |
| Phase 7 | Scheduled Automation | 28 | Completed |
| Phase 8 | Managed Data Delivery | 29 | Completed |
| Phase 9 | Capstone Serverless Architecture | 30 | Completed |

### 30 Daily Labs Completed

This journey demonstrates progressive hands-on exploration of AWS infrastructure, Terraform automation, cloud architecture, serverless development, and event-driven application integration.

---

# 💡 Key Skills Developed

- Infrastructure as Code using Terraform.
- AWS infrastructure provisioning and management.
- Cloud networking and architecture.
- IAM security and access management.
- Serverless application development.
- API Gateway and Lambda integration.
- Event-driven architecture.
- Step Functions workflow orchestration.
- SNS and SQS messaging.
- DynamoDB data management.
- RDS and Redis infrastructure.
- Real-time data streaming.
- Managed data delivery using Kinesis Data Firehose.
- S3 storage and data lake fundamentals.
- Python and Boto3 development.
- Docker and LocalStack-based testing.
- Terraform validation and troubleshooting.
- Infrastructure lifecycle management.
- Cloud architecture and AWS service integration.

---

# 👨‍💻 Author

**Muhammad Jamal**

GitHub: [@MuhammadJamal553](https://github.com/MuhammadJamal553)

Project Repository: [AWS + Terraform Cloud Labs](https://github.com/MuhammadJamal553/aws-terraform-cloud-labs)

---

### ⭐ If you find this project useful, consider giving the repository a star!

**Build. Automate. Architect. Deploy. Learn.**
