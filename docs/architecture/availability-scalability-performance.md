# Availability, Scalability and Performance Architecture

## 1. Purpose

Define how the Financial Transaction Data Platform will maintain
availability, handle increasing workload, protect transaction
consistency, and isolate reporting workloads from OLTP processing.

This document describes conceptual decisions. It does not authorize
infrastructure deployment or establish measured performance guarantees.

## 2. Availability, Resilience and Disaster Recovery

- Availability: ability to serve transaction requests.
- Resilience: ability to withstand or recover from component failures.
- Disaster recovery: ability to restore service and data after major incidents.

These objectives must be evaluated independently.

## 3. Database Responsibilities

### MySQL Primary
- Authoritative transaction database.
- Processes financial writes.
- Enforces ACID transactions and financial integrity.
- Produces binary logs for replication and CDC.

### MySQL Replica
- Supports eligible read workloads.
- Provides a candidate for recovery/failover, subject to the selected design.
- Replication is asynchronous in the initial conceptual architecture.
- Replica lag must be measured.

### Reporting Database
- Receives downstream data.
- Serves reporting and analytical queries.
- Is not authoritative for financial transactions.
- Must be reconciled against the source.

## 4. Read Consistency

- Financial writes go to the primary.
- Immediate read-after-write operations use the primary unless a
  proven consistency mechanism is introduced.
- Replica reads are permitted only where the freshness requirement allows.
- Reporting freshness must be measured independently.
- Stale reads must not be mistaken for failed financial transactions.

## 5. Scaling Strategy

| Component | Scaling approach |
|---|---|
| Application | Horizontal application scaling and connection pooling |
| MySQL primary | Query optimization, vertical scaling and capacity planning |
| MySQL replica | Read distribution and independent replica sizing |
| Debezium | Connector capacity and efficient binlog consumption |
| Kafka | Partitioning and consumer parallelism |
| Reporting database | Independent query, index and storage optimization |

Adding replicas does not automatically increase primary write capacity.
Increasing Kafka partitions does not guarantee ordering across partitions.

## 6. Workload Measurements

The workload model must capture:

- Transactions per second.
- Read/write ratio.
- Concurrent database connections.
- Transaction size and duration.
- p95 and p99 transaction latency.
- Database size and growth rate.
- Binlog generation rate.
- Replica lag.
- CDC capture latency.
- Kafka consumer lag.
- Reporting freshness.

Capacity decisions must be based on measured workload.

## 7. Service Indicators

### Transaction service
- Availability.
- Transaction success rate.
- p95/p99 latency.

### Database replication
- Replica lag.
- Replication errors.
- Replication thread health.

### CDC and Kafka
- CDC capture latency.
- Connector health.
- Consumer lag.
- Event processing failures.

### Reporting
- Reporting freshness.
- Failed records.
- Source-to-reporting reconciliation differences.

## 8. AWS Deployment Alternatives

Evaluate:

1. RDS Single-AZ with a read replica.
2. RDS Multi-AZ DB instance with a separate read replica.
3. RDS Multi-AZ DB cluster.

Evaluate engine/version and regional support, failover behavior,
read requirements, performance, cost and operational complexity.

No option is approved yet.

## 9. Proposed Business Objectives

The Business Case currently proposes:

- Availability: 99.9%.
- RPO: 5 minutes.
- RTO: 30 minutes.

These are proposed objectives, not validated guarantees.
They must be reviewed against failure scenarios, cost and recovery tests.

## 10. Current Architecture Decisions

- MySQL primary remains authoritative.
- Immediate post-write reads must preserve read-after-write consistency.
- Reporting workloads are isolated from normal OLTP processing.
- Replication lag and CDC latency are separate measurements.
- Capacity is established through controlled workload tests.
- Availability and disaster recovery are designed separately.

## 11. Open Decisions

- Required TPS and peak concurrency.
- Maximum acceptable replica lag.
- Reporting freshness objective.
- Workload growth assumptions.
- RDS deployment model.
- Database engine version and regional support.
- Cost ceiling.
- Validated RPO/RTO for each failure class.

## 12. Acceptance Criteria

- Read/write responsibilities are documented.
- Stale-read behavior is understood.
- Scaling responsibilities are assigned to each component.
- Workload measurements are defined.
- Service indicators are identified.
- AWS alternatives and trade-offs are documented.
- Unapproved targets and decisions remain explicitly open.
