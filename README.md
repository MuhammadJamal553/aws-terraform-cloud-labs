# ☁️ AWS + Terraform Cloud Engineering Marathon

### 28 Days of Hands-On AWS Infrastructure Engineering & Infrastructure as Code

[![AWS](https://img.shields.io/badge/AWS-Cloud%20Computing-orange?logo=amazonaws)](https://aws.amazon.com/)
[![Terraform](https://img.shields.io/badge/Terraform-Infrastructure%20as%20Code-7B42BC?logo=terraform)](https://developer.hashicorp.com/terraform)
[![LocalStack](https://img.shields.io/badge/LocalStack-Local%20AWS%20Emulation-00A86B)](https://www.localstack.cloud/)
[![Days](https://img.shields.io/badge/Completed%20Labs-28-success)](https://github.com/MuhammadJamal553/aws-terraform-cloud-labs)
[![License](https://img.shields.io/badge/Status-Active-blue)](https://github.com/MuhammadJamal553/aws-terraform-cloud-labs)

A hands-on cloud engineering journey focused on designing, deploying, automating, testing, and managing AWS infrastructure using **Terraform (HCL)**.

This repository documents 28 progressive daily cloud architecture challenges, covering AWS networking, storage, compute, serverless, databases, security, messaging, event-driven architectures, and real-time data streaming.

Each daily lab contains its own implementation and documentation, creating a structured record of practical cloud engineering experience.

The core development approach follows:

**Build → Deploy → Test → Validate → Destroy → Repeat**

---

# 📌 Project Overview

| Category | Details |
|---|---|
| Project | AWS + Terraform Cloud Engineering Marathon |
| Duration | 28 Daily Labs |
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

---

# 🚀 28-Day AWS Architecture Journey

The marathon is organized into seven technical phases, progressing from foundational AWS services to advanced cloud architecture and automation.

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

### LocalStack Integration

Starting with Day 23, the project documents a transition toward local AWS service emulation using **LocalStack and Docker**.

This approach supports:

- Local infrastructure experimentation.
- Reduced dependency on paid AWS resources.
- Repeatable development and testing.
- Terraform-based resource provisioning against local AWS-compatible endpoints.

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

# 🛠️ Technologies & Tools

## Infrastructure as Code

- Terraform
- HashiCorp Configuration Language (HCL)
- Terraform Variables
- Resource Dependencies
- Terraform State Management
- Infrastructure Provisioning and Destruction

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
| Streaming | DynamoDB Streams, Amazon Kinesis |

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
- Terraform resource lifecycle management.
- Controlled infrastructure cleanup using `terraform destroy`.

**Important:** Terraform destruction is part of the lab lifecycle to avoid leaving unnecessary resources running and accumulating AWS costs.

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
├── Day21-VPCEnd