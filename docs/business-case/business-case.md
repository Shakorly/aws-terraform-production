# Financial Transaction Data Platform
## Business Case — Version 0.1

### 1. Business Problem

Financial transaction platforms must process transactions reliably
while making transaction data available for reporting.

As transaction volume grows, database replication can fall behind.
Reporting workloads can also compete with transaction-processing
workloads for database resources.

This project independently reproduces and investigates these
engineering challenges.

### 2. Business Objectives

- Maintain reliable financial transaction processing.
- Measure and improve MySQL replication performance.
- Make reporting data available with measurable freshness.
- Preserve transaction integrity across data movement.
- Establish tested backup and recovery procedures.
- Automate infrastructure deployment and configuration.
- Provide operational visibility into database and pipeline health.

### 3. Initial Engineering Objectives

| Objective | Initial target |
|---|---|
| Availability | 99.9% |
| RPO | 5 minutes |
| RTO | 30 minutes |
| Transaction integrity | No lost or duplicated committed ledger entries |
| Replication lag | Establish baseline before setting target |
| Reporting freshness | Establish baseline before setting target |

These are proposed objectives and must be validated through
architecture design and controlled testing.

### 4. Business-Critical Workloads

Tier 1 — Mission critical:
- Payment transaction processing
- Ledger posting
- Transaction integrity

Tier 2 — Business critical:
- Transaction history
- Settlement
- Reconciliation

Tier 3 — Supporting:
- Management reporting
- Analytics
- Administrative queries

### 5. Project Scope

In scope:
- MySQL primary and replica
- Transaction workload generation
- Replication performance investigation
- Debezium CDC
- Kafka event distribution
- Reporting data pipeline
- Backup and recovery
- Monitoring and alerting
- Security and infrastructure automation

Initially out of scope:
- Customer-facing banking application
- Real customer or financial data
- Premature Kubernetes deployment
- Unnecessary infrastructure expenditure

### 6. Success Criteria

Success must be demonstrated through:
- TPS and query latency measurements
- Replication lag measurements
- Reporting freshness measurements
- Transaction reconciliation
- Backup restoration and recovery tests
- Failure simulation and recovery records
- Reproducible infrastructure deployment
- Operational documentation

### 7. Deployment Principles

- Use synthetic financial data.
- Preserve the existing Terraform bootstrap.
- Use the existing AWS region configuration as the starting point.
- Deploy incrementally.
- Review infrastructure plans before applying changes.
- Measure costs before creating paid infrastructure.
- Never expose credentials or Terraform state.
- Validate each architectural stage before proceeding.

### 8. Open Business Decisions

- Workload volume and transaction profile
- Replication-lag service objective
- Reporting freshness objective
- Recovery objectives by failure scenario
- AWS development budget
- Production deployment requirements

### 9. Engineering Approach

Business Case
→ Conceptual Design
→ Logical Design
→ Physical Design
→ Deployment
→ Validation and Operations
