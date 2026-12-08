
# ☁️ AWS + Terraform Cloud Engineering Marathon
### 29 Days of Hands-On AWS Infrastructure Engineering & Infrastructure as Code

![AWS](https://img.shields.io/badge/AWS-Cloud%20Computing-orange?logo=amazonaws)
![Terraform](https://img.shields.io/badge/Terraform-Infrastructure%20as%20Code-7B42BC?logo=terraform)
![LocalStack](https://img.shields.io/badge/LocalStack-Local%20AWS%20Emulation-00A86B)
![Docker](https://img.shields.io/badge/Docker-Containerization-2496ED?logo=docker)
![Labs](https://img.shields.io/badge/Completed%20Labs-29-success)
![Status](https://img.shields.io/badge/Status-Active-blue)

A hands-on cloud engineering journey focused on designing, deploying, automating, testing, and managing AWS infrastructure using **Terraform (HCL)**.

This repository documents 29 progressive daily cloud architecture challenges, covering AWS networking, storage, compute, serverless, databases, security, messaging, event-driven architectures, real-time data streaming, and managed data delivery.

Each daily lab contains its own infrastructure implementation and documentation, creating a structured record of practical cloud engineering experience.

The core development approach follows:

**Build → Deploy → Test → Validate → Destroy → Repeat**

---

# 📌 Project Overview

| Category | Details |
|---|---|
| Project | AWS + Terraform Cloud Engineering Marathon |
| Duration | 29 Daily Labs |
| Cloud Platform | Amazon Web Services |
| Infrastructure as Code | Terraform / HCL |
| Local AWS Emulation | LocalStack |
| Container Platform | Docker |
| Main Focus | Cloud Engineering, DevOps & Infrastructure Automation |
| Repository Status | Active |

## 🎯 Project Objectives

- Develop practical AWS cloud infrastructure engineering skills.
- Build reusable and maintainable Terraform configurations.
- Understand AWS networking, security, storage, and compute services.
- Implement serverless and event-driven architectures.
- Automate infrastructure provisioning and management.
- Practice least-privilege IAM and secure cloud configurations.
- Understand resource dependencies and Terraform state management.
- Reduce unnecessary AWS costs through controlled resource lifecycle management.
- Practice local AWS service emulation using Docker and LocalStack.
- Understand real-time data streaming and managed data delivery.
- Develop practical troubleshooting and infrastructure debugging skills.
- Build a portfolio demonstrating hands-on cloud engineering experience.

---

# 🚀 29-Day AWS Architecture Journey

The marathon is organized into eight technical phases, progressing from foundational AWS services to advanced cloud architecture, event-driven automation, and data engineering.

## Phase 1 — Storage, Content Delivery & Serverless Foundations

**Days 1–6**

| Day | Project | AWS Services / Concepts | Documentation |
|---|---|---|---|
| 01 | Private S3 Bucket | Amazon S3, IAM, Bucket Policies | [Day 1](./Day1-ThePrivateS3Bucket/) |
| 02 | CloudFront Content Delivery | CloudFront, S3, Origin Access Control | [Day 2](./Day2-CloudFront/) |
| 03 | Serverless Lambda API | AWS Lambda, API Gateway | [Day 3](./Day3-LambdaAPI/) |
| 04 | SNS Alerts & Notifications | Amazon SNS, Event Notifications | [Day 4](./Day4-SNSAlerts/) |
| 05 | Full-Stack Convergence | AWS Service Integration, Full-Stack Architecture | [Day 5](./Day5-FullStackConvergence/) |
| 06 | DynamoDB Atomic State | DynamoDB, Atomic Counters, State Management | [Day 6](./Day6-DynamoDBState/) |

**Learning Focus:**

- Secure object storage.
- Private S3 bucket configurations.
- CloudFront distribution and origin security.
- Serverless API development.
- Event-driven notifications.
- Integrating multiple AWS services.
- DynamoDB operations and atomic state updates.

---

## Phase 2 — Terraform Automation, Monitoring & Identity

**Days 7–10**

| Day | Project | AWS Services / Concepts | Documentation |
|---|---|---|---|
| 07 | Terraform Variables & Automation | Terraform Variables, Inputs, Reusable Configuration | [Day 7](./Day7-VariablesAutomation/) |
| 08 | CloudWatch Alarms | Amazon CloudWatch, Monitoring, Alarms | [Day 8](./Day8-CloudWatchAlarms/) |
| 09 | Secrets Management | SSM Parameter Store, AWS KMS | [Day 9](./Day9-SecretsManagement/) |
| 10 | IAM Cross-Account Access | IAM Roles, AWS STS, AssumeRole | [Day 10](./Day10-IAMCrossAccount/) |

**Learning Focus:**

- Parameterized Terraform infrastructure.
- Infrastructure automation.
- Cloud monitoring and alerting.
- Secure configuration and secrets management.
- Encryption using AWS KMS.
- Cross-account access and IAM role assumption.
- Reusable Terraform configuration.

---

## Phase 3 — Databases, Caching, Global DNS & Edge Security

**Days 11–14**

| Day | Project | AWS Services / Concepts | Documentation |
|---|---|---|---|
| 11 | RDS PostgreSQL | Amazon RDS, PostgreSQL, Database Infrastructure | [Day 11](./Day11-RDSPostgres/) |
| 12 | ElastiCache Redis | Amazon ElastiCache, Redis | [Day 12](./Day12-ElasticCacheRedis/) |
| 13 | Global Route 53 | Amazon Route 53, DNS, Multi-Region Routing | [Day 13](./Day13-GlobalRoute53/) |
| 14 | Edge Security with WAF | AWS WAFv2, CloudFront, Web Security | [Day 14](./Day14-EdgeSecurityWAF/) |

**Learning Focus:**

- Managed relational database infrastructure.
- In-memory caching.
- DNS management and routing.
- Multi-region architecture concepts.
- Web application firewall configurations.
- Edge security and traffic protection.
- Database and application infrastructure integration.

---

## Phase 4 — Compute, Containers & Messaging

**Days 15–18**

| Day | Project | AWS Services / Concepts | Documentation |
|---|---|---|---|
| 15 | EC2 Auto Scaling | EC2, Auto Scaling Groups, Application Load Balancer | [Day 15](./Day15-AutoScalingEC2/) |
| 16 | ECS Fargate | Amazon ECS, AWS Fargate, Container Deployment | [Day 16](./Day16-ECSFargate/) |
| 17 | SQS Dead-Letter Queue | Amazon SQS, DLQ, Message Processing | [Day 17](./Day17-SQSDeadLetterQueue/) |
| 18 | SNS Message Filtering | Amazon SNS, Subscription Filters, Message Routing | [Day 18](./Day18-SNSMessageFiltering/) |

**Learning Focus:**

- Elastic compute infrastructure.
- Auto Scaling and load balancing.
- Containerized application deployment.
- Managed container orchestration.
- Asynchronous messaging.
- Dead-letter queues and message filtering.
- Event-based message distribution.

---

## Phase 5 — Compliance, Advanced Networking & Private DNS

**Days 19–22**

| Day | Project | AWS Services / Concepts | Documentation |
|---|---|---|---|
| 19 | S3 Replication & Compliance | S3 Cross-Region Replication, Object Lock | [Day 19](./Day19-S3ReplicationCompliance/) |
| 20 | Transit Gateway & VPC Peering | AWS Transit Gateway, VPC Peering | [Day 20](./Day20-TransitGatewayPeering/) |
| 21 | VPC Endpoints & PrivateLink | VPC Endpoints, AWS PrivateLink | [Day 21](./Day21-VPCEndpointsPrivateLink/) |
| 22 | Route 53 Private DNS | Route 53 Private Hosted Zones, Private DNS | [Day 22](./Day22-Route53PrivateDNS/) |

**Learning Focus:**

- Cross-region data replication.
- S3 data protection and retention.
- Secure multi-VPC connectivity.
- Transit Gateway architecture.
- Private connectivity to AWS services.
- Internal DNS resolution.
- Private network architecture.

---

## Phase 6 — Event-Driven Orchestration & Real-Time Streaming

**Days 23–27**

| Day | Project | AWS Services / Concepts | Documentation |
|---|---|---|---|
| 23 | Step Functions | AWS Step Functions, Workflow Orchestration | [Day 23](./Day23-StepFunctions/) |
| 24 | EventBridge Routing | Amazon EventBridge, Custom Event Buses | [Day 24](./Day24-EventBridgeRouting/) |
| 25 | DynamoDB Streams | DynamoDB Streams, Change Data Capture (CDC) | [Day 25](./Day25-DynamoDBStreams/) |
| 26 | API Gateway to SQS Proxy | API Gateway, SQS, Velocity Template Language (VTL) | [Day 26](./Day26-APIGatewaySQSProxy/) |
| 27 | Kinesis Data Streams | Amazon Kinesis, Real-Time Data Streaming | [Day 27](./Day27-KinesisDataStreams/) |

**Learning Focus:**

- Serverless workflow orchestration.
- Event-driven application architecture.
- Custom event routing.
- Database change data capture.
- API-to-message-queue integration.
- Request transformation using VTL.
- Real-time data streaming.
- Event-driven data processing.

### LocalStack Integration

Starting with Day 23, the project documents a transition toward local AWS service emulation using **LocalStack and Docker**.

This approach supports:

- Local infrastructure experimentation.
- Reduced dependency on paid AWS resources.
- Repeatable development and testing.
- Terraform-based resource provisioning against local AWS-compatible endpoints.
- Testing AWS service integrations in a controlled environment.

---

## Phase 7 — Scheduled Automation & Event-Driven Execution

**Day 28**

| Day | Project | AWS Services / Concepts | Documentation |
|---|---|---|---|
| 28 | EventBridge Scheduler | Amazon EventBridge Scheduler, Scheduled Automation | [Day 28](./Day28-EventBridgeScheduler/) |

**Learning Focus:**

- Scheduled cloud automation.
- Time-based event execution.
- Event-driven infrastructure workflows.
- Terraform-managed scheduling resources.
- Understanding the role of scheduled execution in cloud architectures.

Day 28 extends the event-driven architecture journey by introducing scheduled execution alongside the event-routing and streaming concepts developed in previous labs.

---

## Phase 8 — Managed Data Delivery & Data Lake Architecture

**Day 29**

| Day | Project | AWS Services / Concepts | Documentation |
|---|---|---|---|
| 29 | Kinesis Data Firehose | Amazon Kinesis Data Firehose, S3, IAM, Extended S3 Destination | [Day 29](./Day29-KinesisDataFirehose/) |

### Day 29 — Kinesis Data Firehose to Amazon S3

This lab introduces managed streaming data delivery using Amazon Kinesis Data Firehose and Terraform.

The infrastructure provisions an S3 data lake destination and configures Firehose to deliver streaming data into S3 using an IAM execution role.

**Key Infrastructure Components:**

- Amazon S3 data lake destination bucket.
- IAM role trusted by `firehose.amazonaws.com`.
- IAM inline policy granting required S3 permissions.
- Amazon Kinesis Data Firehose delivery stream.
- Extended S3 destination configuration.
- Date-based S3 object prefixes.
- Dedicated error-output prefix.
- Configurable delivery buffering.
- Terraform outputs for the Firehose stream name and destination bucket.

**Data Organization:**

The delivery stream uses a date-based S3 prefix:

```text
clickstream/
└── year=YYYY/
    └── month=MM/
        └── day=DD/
```

Failed delivery records use a separate error prefix:

```text
errors/
└── <firehose-error-output-type>/
```

**Terraform Configuration Highlights:**

- AWS provider configuration.
- LocalStack-compatible Firehose, IAM and S3 endpoints.
- IAM trust relationship and S3 access policy.
- Terraform resource dependencies.
- Extended S3 delivery configuration.
- Buffering size of 1 MB.
- Buffering interval of 60 seconds.
- Terraform output values.

**Learning Focus:**

- Understanding managed data delivery.
- Difference between Kinesis Data Streams and Kinesis Data Firehose.
- Configuring Firehose delivery destinations.
- IAM service roles and permissions.
- S3 data lake architecture.
- Time-based data partitioning.
- Error-output handling.
- Terraform integration with LocalStack.
- Infrastructure provisioning and resource dependencies.

**Architecture Overview:**

```text
        Streaming Data
              |
              v
    Kinesis Data Firehose
              |
              | Extended S3 Destination
              |
              v
       IAM Execution Role
              |
              v
       Amazon S3 Bucket
              |
       +------+------+
       |             |
       v             v
  Clickstream      Errors
  Data Prefix    Error Prefix
       |
       v
  Year / Month / Day
  Data Organization
```

Day 29 extends the previous streaming architecture by introducing managed delivery and persistent S3 storage.

---

# 🛠️ Technologies & Tools

## Infrastructure as Code

- Terraform
- HashiCorp Configuration Language (HCL)
- Terraform Variables
- Resource Dependencies
- Terraform State Management
- Infrastructure Provisioning and Destruction
- Terraform Outputs
- AWS Provider Configuration
- LocalStack Endpoint Configuration

## AWS Services

| Category | Services |
|---|---|
| Storage | Amazon S3 |
| Content Delivery | Amazon CloudFront |
| Compute | Amazon EC2, Auto Scaling |
| Serverless | AWS Lambda |
| API Management | Amazon API Gateway |
| Databases | Amazon RDS, DynamoDB |
| Caching | Amazon ElastiCache / Redis |
| Networking | VPC, Transit Gateway, VPC Peering |
| DNS | Amazon Route 53 |
| Security | IAM, KMS, AWS WAF |
| Monitoring | Amazon CloudWatch |
| Messaging | Amazon SNS, Amazon SQS |
| Containers | Amazon ECS, AWS Fargate |
| Orchestration | AWS Step Functions |
| Event-Driven Architecture | Amazon EventBridge |
| Streaming | DynamoDB Streams, Amazon Kinesis Data Streams |
| Data Delivery | Amazon Kinesis Data Firehose |

## Local Development & Automation

- Docker
- LocalStack
- Git
- GitHub
- PowerShell / Command Line
- Terraform CLI

---

# 🔐 Security & Infrastructure Lifecycle

Security and resource lifecycle management are important parts of this learning journey.

Key areas include:

- IAM least-privilege access principles.
- Private S3 bucket configurations.
- Encryption and AWS KMS integration.
- Secure parameter and secrets management.
- Cross-account IAM role assumption.
- VPC isolation and private endpoints.
- Web application firewall protection.
- S3 Object Lock and compliance concepts.
- Secure IAM service roles for AWS integrations.
- Restricting S3 access to required resources.
- Terraform resource lifecycle management.
- Controlled infrastructure cleanup using `terraform destroy`.

**Important:** Terraform destruction is part of the lab lifecycle to avoid leaving unnecessary resources running and accumulating AWS costs.

LocalStack is also used to experiment with supported AWS services locally, reducing unnecessary dependency on paid AWS resources.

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
│
├── .gitignore
└── README.md
```

---

# ⚙️ Getting Started

## Prerequisites

Install the following tools before working with the labs:

| Tool | Purpose |
|---|---|
| Git | Version control |
| Terraform | Infrastructure provisioning |
| Docker | Container management |
| LocalStack | Local AWS service emulation |
| AWS CLI | AWS command-line interaction |
| Code Editor | Terraform development |

## Clone the Repository

```bash
git clone https://github.com/MuhammadJamal553/aws-terraform-cloud-labs.git

cd aws-terraform-cloud-labs
```

## Navigate to a Lab

For example, Day 29:

```bash
cd Day29-KinesisDataFirehose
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

## Deploy Infrastructure

```bash
terraform apply
```

Review the planned changes before confirming deployment.

## Destroy Infrastructure

```bash
terraform destroy
```

**Note:** Commands and required configuration may differ between individual labs. Follow the README and implementation instructions inside each daily project.

---

# 📈 Learning Progress

| Phase | Focus | Days |
|---|---|---|
| Phase 1 | Storage, CDN & Serverless | 1–6 |
| Phase 2 | Terraform, Monitoring & IAM | 7–10 |
| Phase 3 | Databases, DNS & Security | 11–14 |
| Phase 4 | Compute, Containers & Messaging | 15–18 |
| Phase 5 | Compliance & Advanced Networking | 19–22 |
| Phase 6 | Event-Driven Architecture & Streaming | 23–27 |
| Phase 7 | Scheduled Automation | 28 |
| Phase 8 | Managed Data Delivery & Data Lakes | 29 |

**Total documented daily labs: 29**

The repository is an ongoing practical learning project. New labs will continue expanding the coverage of AWS architecture, Terraform automation, DevOps practices, and cloud engineering.

---

# 🎓 Key Skills Developed

Through these projects, the journey covers practical experience in:

- Infrastructure as Code using Terraform.
- AWS resource provisioning and management.
- Cloud networking and architecture.
- Serverless application infrastructure.
- IAM security and access management.
- Cloud monitoring and alerting.
- Container orchestration.
- Asynchronous messaging systems.
- Event-driven architectures.
- Database infrastructure and caching.
- Real-time data streaming.
- Managed streaming data delivery.
- S3-based data lake architecture.
- Local AWS emulation using Docker and LocalStack.
- Infrastructure troubleshooting and lifecycle management.
- Git and GitHub version control.

---

# 🎯 Project Direction

The goal of this marathon is to develop practical cloud engineering capabilities by building real infrastructure rather than relying exclusively on theoretical learning.

The project emphasizes:

1. Understanding AWS architecture and service integration.
2. Writing infrastructure configurations using Terraform.
3. Applying security and least-privilege principles.
4. Testing and troubleshooting infrastructure.
5. Understanding cloud automation and resource lifecycle.
6. Developing increasingly advanced cloud architectures.
7. Building demonstrable projects for a professional cloud engineering portfolio.

Future labs will continue exploring advanced AWS services, Terraform practices, automation, observability, and DevOps engineering.

---

# 👨‍💻 Author

**Muhammad Jamal**

GitHub: [@MuhammadJamal553](https://github.com/MuhammadJamal553)

Project Repository: [AWS + Terraform Cloud Engineering Marathon](https://github.com/MuhammadJamal553/aws-terraform-cloud-labs)

---

⭐ If you find this project useful, consider giving the repository a star!

**Build. Automate. Deploy. Learn. Repeat.**
