# ☁️ Ephemeral AWS Cloud Architecture Practice Marathon

> **27 Days of Hands-On AWS + Terraform Infrastructure Engineering**

This repository documents my **Build → Deploy → Test → Destroy → Repeat** AWS cloud engineering marathon, covering 27 progressive architecture challenges up to Day 27 (including Step Functions, EventBridge, DynamoDB Streams, API Gateway REST-to-SQS proxies, and Kinesis Data Streams). It also details a transition to LocalStack (Docker) for zero-cost local emulation starting on Day 23.

---

## 🎯 Project Objectives & Architectural Journey (Days 1–27)

- **Phase 1 (Days 1–6):** Storage, Delivery & Serverless Foundations (S3, CloudFront/OAC, Lambda/API Gateway, SNS, DynamoDB atomic counters).
- **Phase 2 (Days 7–10):** Automation, Observability & Identity (Parameterized Terraform, CloudWatch alarms, SSM Parameter Store/KMS, STS AssumeRole).
- **Phase 3 (Days 11–14):** Data Tier & Global Resilience (RDS PostgreSQL, ElastiCache Redis, Multi-region Route 53, WAFv2 edge security).
- **Phase 4 (Days 15–18):** Compute, Containers & Messaging (EC2 Auto Scaling/ALB, ECS Fargate, SQS Dead-Letter Queues, SNS filtering).
- **Phase 5 (Days 19–22):** Compliance, Networking & DNS (S3 Cross-Region Replication + Object Lock, Transit Gateway & VPC Peering, VPC Endpoints, Route 53 Private Hosted Zones).
- **Phase 6 (Days 23–27):** Event-Driven Orchestration & Real-Time Streaming (Step Functions, EventBridge custom buses, DynamoDB Streams CDC, API Gateway-to-SQS VTL proxies, Kinesis Data Streams).

---

## 🧠 Skills Developed & Repository Structure

- **Core Technologies:** Terraform (LocalStack emulation, provider aliases, `for_each`, `count`), AWS S3, CloudFront, Lambda, API Gateway, SNS, SQS, DynamoDB, RDS, ElastiCache, VPC/Transit Gateway, Route 53, ECS Fargate, Step Functions, EventBridge, and Kinesis.
- **Security & Lifecycle:** Least-privilege IAM, KMS encryption, WAFv2, WORM Object Lock, SSM Session Manager, and strict `terraform destroy` discipline.

```text
aws-terraform-cloud-labs/
├── Day1-ThePrivateS3Bucket/ ... Day27-KinesisDataStreams/
├── .gitignore
└── README.md
```

## 📈 Current Progress

```text
AWS + Terraform Practice Marathon
███████████████████████████ 27 Architecture Challenges Completed (Active)
```

**Author:** Muhammad Jamal Khan (BS Computer Science | Cloud / DevOps / Cybersecurity Learner / Agentic AI / Power BI / Odoo | GitHub: `MuhammadJamal553`)
