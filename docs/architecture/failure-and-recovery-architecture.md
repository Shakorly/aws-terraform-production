# Failure and Recovery Architecture

## 1. Purpose

Define failure scenarios, recovery responsibilities, data protection
requirements and validation procedures for the Financial Transaction
Data Platform.

## 2. Recovery Principles

- A replica is not a backup.
- Failover is not the same as point-in-time recovery.
- Asynchronous replication can lose transactions during failover.
- Recovery must protect financial integrity.
- Restores must be validated before production use.
- CDC and Kafka recovery are separate from MySQL recovery.
- Recovery procedures must be tested.

## 3. Failure Scenarios

| Component | Failure | Recovery direction |
|---|---|---|
| MySQL primary | Instance failure | Validate and promote replica or use managed failover |
| MySQL replica | Replication stopped | Diagnose, repair or rebuild |
| Debezium | Connector stopped | Resume from valid offset while source binlogs remain available |
| MySQL binlogs | Required logs purged | Evaluate snapshot and reconciliation recovery |
| Kafka | Broker/service unavailable | Restore service and validate event processing |
| Reporting consumer | Consumer stopped | Resume safely with idempotent processing |
| Reporting DB | Database unavailable | Restore or rebuild from recoverable sources |
| Financial data | Accidental deletion | Isolated restore and point-in-time recovery |
| AWS region | Regional outage | Execute regional disaster-recovery plan |

## 4. Primary Failure and Failover

Before promotion:

1. Confirm the failure and affected business services.
2. Determine whether the original primary is unreachable or partitioned.
3. Fence the old primary to prevent split-brain writes.
4. Inspect replica health and replication errors.
5. Check received and executed GTID positions.
6. Estimate possible transaction loss.
7. Obtain required operational approval.
8. Promote the selected replica.
9. Redirect application connections.
10. Validate transaction processing and consistency.

Asynchronous replication does not guarantee zero data loss.

## 5. Replica Failure

- Verify primary health.
- Inspect replica I/O and SQL thread status.
- Identify the exact replication error.
- Check source binlog availability.
- Check storage, network and resource constraints.
- Repair or rebuild the replica.
- Validate replication position and data consistency.

Do not blindly skip replication errors.

## 6. Backup and Recovery Methods

| Method | Purpose |
|---|---|
| Multi-AZ failover | Recover from supported infrastructure failures |
| Replica promotion | Restore service after primary failure |
| Backup restore | Recover from saved database backup |
| Point-in-time recovery | Recover to a selected time before data damage |
| Cross-region recovery | Recover after a regional disaster |

A replica is not a substitute for independent backups.

## 7. Logical Data Recovery

For accidental deletion or corruption:

1. Contain the incident.
2. Preserve logs and audit evidence.
3. Identify the incident time and recovery point.
4. Restore to a separate recovery instance.
5. Apply available transaction logs.
6. Validate schema and financial integrity.
7. Reconcile recovered records.
8. Approve controlled restoration or data correction.
9. Resume service and monitor.

Do not overwrite the production database with an unvalidated restore.

## 8. CDC and Kafka Recovery

### Debezium
- Monitor connector state and capture latency.
- Preserve source binlogs for the required recovery window.
- Resume from valid connector offsets.
- Evaluate snapshot and reconciliation if required binlogs are unavailable.

### Kafka
- Monitor broker health and topic availability.
- Preserve required producer/connector state.
- Recover event publishing.
- Verify consumer offsets and processing backlog.

### Reporting consumer
- Resume from committed offsets.
- Make event processing idempotent.
- Detect duplicates and missing records.
- Reconcile reporting data with the authoritative source.

## 9. Incident Lifecycle

1. Detect.
2. Contain.
3. Assess.
4. Recover.
5. Validate.
6. Resume.
7. Review.

Every incident must record its timeline, business impact, data loss,
recovery duration and corrective actions.

## 10. Recovery Objectives

The Business Case currently proposes:

- Availability: 99.9%.
- RPO: 5 minutes.
- RTO: 30 minutes.

These are proposed objectives, not validated guarantees.

Separate objectives are required for:

- Primary instance/AZ failure.
- Accidental deletion or corruption.
- CDC/Kafka interruption.
- Reporting database loss.
- Regional disaster.

Reporting freshness must be measured separately from OLTP RPO.

## 11. Recovery Validation

Recovery tests must verify:

- Database availability.
- Application reconnection.
- Transaction integrity.
- GTID and replication health.
- CDC continuity.
- Kafka event processing.
- Reporting freshness.
- Ledger balance and reconciliation.
- Actual RPO and RTO achieved.

## 12. Open Decisions

- Failover automation versus controlled manual promotion.
- Replica promotion and fencing mechanism.
- Backup retention and cross-region strategy.
- Binlog retention period.
- CDC offset and snapshot recovery procedure.
- Reporting rebuild strategy.
- RPO/RTO by failure class.
- Recovery test frequency.
- Recovery approval responsibilities.

## 13. Acceptance Criteria

- Failure scenarios are documented.
- Recovery responsibilities are assigned.
- Failover and restore are distinguished.
- Financial data integrity is included in recovery validation.
- CDC and Kafka recovery are covered independently.
- Proposed objectives are not represented as proven guarantees.
