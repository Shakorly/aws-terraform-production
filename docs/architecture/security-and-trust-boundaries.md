# Security and Trust Boundaries
## Conceptual Design — Version 0.1

### 1. Purpose

Define the security boundaries, identities, access controls,
threats and protection requirements for the Financial
Transaction Data Platform.

### 2. Security Zones

Zone 1: Infrastructure Administration
- Terraform
- AWS IAM
- Deployment operators

Zone 2: Transaction Processing
- MySQL primary
- Application identities

Zone 3: Database Replication
- MySQL replica
- Dedicated replication identity

Zone 4: CDC and Event Distribution
- Debezium
- Kafka
- Connector and producer identities

Zone 5: Reporting
- Reporting database
- Reporting consumers
- Read-only reporting users

Zone 6: Observability and Audit
- Monitoring
- Logs
- Alerts
- Audit records

### 3. Identity and Access Requirements

DBA administrator:
Approved database administration.

Application writer:
Required transaction operations only.

Replication identity:
Required MySQL replication privileges only.

Debezium identity:
Required binlog, snapshot and metadata privileges.

Kafka producer:
Write access to designated topics.

Reporting consumer:
Read access to designated topics.

Reporting database writer:
Write access to reporting data only.

Reporting analyst:
Approved read-only access.

Terraform deployment identity:
Required infrastructure provisioning permissions.

Service identities must not be shared unnecessarily.

### 4. Authentication and Authorization

- Unique identities for human users and services.
- Least-privilege access.
- Role-based database access.
- Resource-level Kafka authorization.
- Controlled privileged access.
- Periodic access review.
- No shared DBA credentials for applications.

### 5. Network Security

- Database services must not be publicly accessible.
- Restrict access through private networking.
- Apply security groups with explicit source and destination rules.
- Permit only required service communication.
- Protect administrative access.
- Use TLS for supported service connections.

### 6. Encryption

At rest:
- Database storage
- Backups
- Event storage
- Terraform state

In transit:
- Application-to-database connections
- Database replication
- CDC connections
- Kafka communication
- Administrative connections

Encryption keys must have controlled access and lifecycle management.

### 7. Secrets Management

- No credentials committed to Git.
- No hardcoded passwords in Terraform.
- Separate identities and secrets by environment.
- Controlled secret distribution.
- Rotation procedures.
- Avoid exposing secrets in command output and logs.

### 8. Financial Data Protection

- Do not expose passwords, tokens or unnecessary account details.
- Restrict access to financial records.
- Preserve audit history.
- Protect backups.
- Separate reporting access from financial write access.
- Use synthetic data in the development environment.

### 9. Threat Model

Spoofing:
Unauthorized identity impersonation.

Tampering:
Unauthorized modification of records or infrastructure.

Repudiation:
Inability to establish who performed an operation.

Information Disclosure:
Unauthorized exposure of financial or infrastructure data.

Denial of Service:
Disruption of database or event-processing availability.

Elevation of Privilege:
Unauthorized acquisition of administrative permissions.

### 10. Threat Mitigations

- Unique identities and authentication controls.
- Least-privilege permissions.
- Private networking.
- Encryption at rest and in transit.
- Auditing and monitoring.
- Protected backups and Terraform state.
- Restricted administrative access.
- Financial transaction reconciliation.
- Credential rotation and incident response.

### 11. AWS Security Components To Evaluate

- VPC and private subnets
- Security groups
- IAM
- KMS
- Secrets Manager
- CloudTrail
- CloudWatch
- Backup controls
- Security Hub and GuardDuty as later security extensions

Final selection must consider requirements, operational value and cost.

### 12. Security Acceptance Criteria

- Every service has a documented identity.
- Every identity has an approved permission boundary.
- Database access is restricted to required services.
- Public database access is prohibited.
- Credentials are not stored in source control.
- Sensitive data is protected in transit and at rest.
- Privileged actions are auditable.
- Backup and Terraform state access is restricted.
- Security failure scenarios are tested.

### 13. Outstanding Decisions

- Final authentication mechanism for each service.
- Exact MySQL privilege sets.
- Kafka authentication and ACL model.
- Key-management strategy.
- Secrets rotation policy.
- Audit retention period.
- Development and production access separation.
- Security monitoring and response requirements.
