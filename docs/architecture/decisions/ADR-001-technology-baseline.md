# ADR-001: Technology Baseline

## Status

Proposed - pending conceptual architecture approval.

## Context

The Financial Transaction Data Platform must demonstrate:

- Reliable OLTP processing.
- MySQL replication and lag investigation.
- CDC and event distribution.
- Reporting workload isolation.
- AWS infrastructure provisioning.
- Linux and database operations.
- Recovery, security and observability.

Technology choices must support these objectives without introducing
unnecessary complexity into the initial implementation.

## Decisions

| Area | Proposed technology |
|---|---|
| OLTP engine | MySQL 8.4 LTS |
| AWS database hosting | Amazon RDS for MySQL |
| Infrastructure as Code | Terraform |
| Host configuration | Ansible |
| CDC | Debezium |
| Event streaming | Apache Kafka |
| Workload generator | Go |
| AWS monitoring | CloudWatch |
| Extended monitoring | PMM, Prometheus, Grafana and OpenTelemetry |
| Reporting store | Separate relational database |

## Alternatives Considered

### Database
- MySQL
- PostgreSQL
- SQL Server

MySQL is selected for the initial implementation because it directly
supports the replication and binlog CDC problem being reproduced.

### Database Hosting
- Amazon RDS
- Self-managed MySQL on EC2

RDS is proposed for the initial AWS deployment to focus on managed
database platform engineering. EC2 remains a possible later comparison.

### CDC
- Debezium
- AWS Database Migration Service
- Custom binlog consumer

Debezium is proposed for direct CDC and Kafka integration.

### Event Distribution
- Apache Kafka
- Amazon SQS
- Amazon Kinesis Data Streams

Kafka is proposed for partitioning, consumer groups, event replay
and offset management.

### Infrastructure Provisioning
- Terraform
- Manual AWS Console provisioning

Terraform is selected for repeatability, reviewability and reusable
infrastructure modules.

### Configuration Management
- Ansible
- Shell scripts
- Terraform provisioners

Ansible is proposed for repeatable host configuration. Shell scripts
remain supporting tools.

## Consequences

Positive:
- Clear separation of OLTP, CDC and reporting responsibilities.
- Reproducible infrastructure.
- Practical exposure to production database operations.
- Measurable replication and event-processing behavior.

Trade-offs:
- Kafka and Debezium increase operational complexity.
- RDS reduces underlying OS control.
- Multiple monitoring tools can create duplication.
- AWS infrastructure creates ongoing costs.
- Compatibility between selected engine, connector and service versions
  must be verified.

## Constraints

- Synthetic financial data only.
- No changes to the existing live business application.
- No production deployment before design and cost approval.
- No unsupported exactly-once delivery claims.
- No infrastructure sizing without workload evidence.

## Outstanding Validation

- MySQL 8.4 compatibility with selected Debezium connector.
- AWS RDS feature and engine-version compatibility.
- Kafka deployment model and cost.
- Reporting database engine.
- Monitoring stack and operational footprint.
- Regional availability and service pricing.
- Workload and recovery objectives.

## Approval

Pending formal conceptual architecture review.
