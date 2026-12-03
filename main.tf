Implement Standardized Secure Azure Kubernetes Application Platform Service

Feature Description

As an application team, I want to request a standardized Azure Kubernetes application platform by providing application context, environment, Git repository, workload size, service level, and an optional database, so that I can deploy applications to a secure, resilient, compliant, observable, and operationally supported platform without designing the underlying Azure infrastructure.

The service assumes that persistent application data is stored outside the Kubernetes cluster in a managed database or another approved external data service. Kubernetes workloads are treated as stateless or recoverable from source configuration and external services. Therefore, the service-level RPO commitments apply only to the selected database, while Kubernetes recovery is governed by platform restoration procedures and RTO objectives.

The feature includes the infrastructure template, shared platform integrations, CIS , formal service description, operational documentation, and handover to RUN.

Business Value

Expands the catalogue of reusable changes and reduces reliance on non-standard change requests.

The service gives application teams a standardized deployment model in which networking, security, backup, database recovery, GitOps, monitoring, privileged access, compliance, and operational ownership are configured consistently.

Expected Benefits

Minimize technical input required from application teams.

Standardize Azure Kubernetes deployments.

Maintain traceability between applications, environments, Git repositories, and Azure resources.

Reduce VNet IP consumption through overlay networking.

Enforce separation between system and application workloads.

Apply default-deny network policies.

Standardize Application Gateway for Containers, WAF, NSG, Key Vault, private connectivity, and backup controls.

Store persistent application data outside the Kubernetes cluster.

Apply service-level RPO commitments specifically to managed databases.

Recover stateless Kubernetes workloads through infrastructure and GitOps redeployment.

Centralize Kubernetes application deployment through Argo CD.

One ARGO CD per environment (Dev, Test, Acc, Prod)

Centralize monitoring through Log Analytics and Managed Grafana.

Support managed PostgreSQL PaaS and Azure SQL.

Establish a demonstrable CIS-aligned security baseline.

Standardize privileged administration through Azure PIM.

Deliver a formally described service that can be handed over to and accepted by RUN.

Key Characteristics

Characteristic

Requirement

Service model

Standardized Azure Kubernetes application platform

Application context

Mandatory application name or identifier

Environment context

Mandatory environment classification

Source repository

Mandatory authorized Git repository

Workload sizes

Small, Medium, Big

Service levels

Bronze, Silver, Gold

Database options

None, PostgreSQL PaaS, Azure SQL

Persistent data

Stored outside the Kubernetes cluster

Kubernetes workload model

Stateless or externally persisted

RPO applicability

Database only

Kubernetes recovery

Infrastructure restoration and GitOps redeployment

Kubernetes networking

Overlay networking

Network policy

Default deny

Ingress

Azure Application Gateway with WAF

Secrets

Azure Key Vault and External Secrets Operator

Certificates

cert-manager

GitOps

Central Argo CD

Monitoring

Central Log Analytics and Managed Grafana

Compliance

Applicable CIS benchmarks

Kubernetes protection

Platform configuration and cluster-resource backup

Database protection

Service-level-driven database backup and recovery

Privileged access

Azure PIM

System pool

Always 2 nodes

Application placement

Worker pool only

Time criticality

RTO applies to service restoration; RPO applies only to the database

Risk reduction

Standardized security, recovery, compliance, and operational controls

Service lifecycle

Service description, operational readiness, handover, and RUN acceptance

Dependencies

Azure Platform Team

Kubernetes Platform Team

Network and Security Team

Identity and Access Management Team

Governance, Risk, and Compliance Team

Information Security and NIS2 stakeholders

Monitoring and Observability Team

Argo CD or GitOps Platform Team

Database Platform Team

Backup and Recovery Team

RUN Team

Service Managers

Service Catalogue or request-management team

Application teams

Exact ownership and organizational team names remain to be confirmed.

Non-Functional Requirements

Availability and Recoverability

The service assumes that Kubernetes workloads do not store persistent application data inside the cluster.

The selected service level determines database backup, database recovery, and overall service restoration requirements.

Service level

Database RPO

Service RTO

Retention

Bronze

Maximum 24 hours

2 Months

Maximum 15 prod and 8 days non-prod

Silver

Maximum 24 hours

4,8,24,48 hours

Maximum 15 prod and 8 days non-prod

Gold

Maximum 15 minutes

4,8,24,48 hours

Maximum 15 prod and 8 days non-prod

The following interpretation applies:

RPO applies only to PostgreSQL PaaS or Azure SQL when a database is selected.

Kubernetes workloads are expected to be stateless.

Kubernetes application definitions are recovered from the authorized Git repository through Argo CD.

Platform infrastructure is recovered through the approved infrastructure-as-code deployment.

Kubernetes cluster-resource backups may protect configuration and operational resources, but they are not the authoritative recovery source for application data.

If no database is selected, no application-data RPO is provided by this service.

The maximum four-hour RTO applies to restoring the service to an operational state, subject to documented dependencies.

Any application that stores persistent data inside Kubernetes violates the service design and is outside the committed recovery model.

Security and Compliance

The solution shall be assessed against applicable CIS benchmarks.

The applicable benchmark and version shall be recorded.

Applicable NIS2 requirements shall be mapped to technical and operational controls.

Compliance evidence shall be retained.

Deviations shall be documented, risk-assessed, approved, and assigned an owner and review date.

Application Gateway shall use WAF.

NSGs and their rules shall be deployed through the template.

Kubernetes network policy shall implement default deny.

Key Vault shall use private connectivity.

Application workloads shall only run on worker nodes.

External Secrets Operator shall retrieve authorized secrets from Key Vault.

cert-manager shall use an approved certificate issuer.

Privileged Azure administration shall use Azure PIM.

Access shall follow least privilege and separation of duties.

Security and administrative logs shall be sent to the approved monitoring solution.

Required exceptions to default-deny networking shall be explicit and testable.

Compliance validation shall be automated where technically feasible.

Data Persistence

Persistent application data shall not be stored on Kubernetes node disks.

Persistent application data shall not depend on Kubernetes persistent volumes unless separately reviewed and approved.

Supported relational data shall be stored in PostgreSQL PaaS or Azure SQL.

Other external data services require a separate assessment.

Temporary files, caches, and ephemeral processing data may be stored in the cluster when loss does not affect the documented RPO.

Applications shall be designed to tolerate pod rescheduling and cluster recreation.

The external database shall be the system of record for data covered by the service-level RPO.

Database connection credentials shall be delivered through Key Vault and External Secrets Operator.

Operability

Operational readiness shall include:

Approved service description.

Defined service owner and RUN owner.

Support model and service boundaries.

Operational runbooks.

Monitoring dashboards and actionable alerts.

Database backup and recovery procedures.

Kubernetes rebuild and restoration procedures.

Argo CD recovery and resynchronization procedures.

PIM access procedures.

Incident and escalation procedures.

Security incident handling.

Compliance evidence and exception handling.

Known limitations and errors.

Formal handover and operational acceptance.

Stakeholders

Application and workload teams

Product Owner

Service Owner

Azure Platform Engineering

Kubernetes Platform Engineering

Network Engineering

Security Engineering

Information Security and Compliance

Identity and Access Management

Database Platform Engineering

Backup and Recovery

Monitoring and Observability

GitOps or Argo CD Platform Team

RUN or Operations

Service Management

Internal Audit or Assurance, where applicable

Acceptance Criteria

The service request captures application, environment, Git repository, workload size, service level, and database choice.

The Kubernetes environment is provisioned through the standardized template.

Persistent application data is stored outside Kubernetes.

RPO commitments are applied only to the selected database.

Application deployment state can be recovered from Git through Argo CD.

The system node pool contains two nodes.

Application workloads are restricted to worker nodes.

Overlay networking and default-deny network policies are active.

Application Gateway for containers, WAF, NSGs, Key Vault private connectivity, cert-manager, External Secrets Operator, GitOps, backup, and monitoring are implemented.

PostgreSQL PaaS and Azure SQL are available as optional database choices.

CIS compliance is assessed against an identified benchmark and version.

A service description and operational documentation are completed.

The service is handed over to and accepted by RUN.

Notes / Additional Context

The intended result is a managed platform service rather than only an infrastructure-as-code template.

Mandatory request fields are:

Application

Environment

Git repository

Workload size

Service level

Database option

The recovery design deliberately separates:

Application data recovery, which is based on the selected managed database and its service-level RPO.

Kubernetes platform recovery, which is based on infrastructure-as-code, cluster configuration backup, and platform automation.

Application deployment recovery, which is based on the Git repository and central Argo CD.

Secret recovery, which is based on Azure Key Vault as the authoritative source.



Requirements

Service Request Inputs

Input

Requirement

Application

Mandatory application name or identifier

Environment

Mandatory environment classification

Git repository

Mandatory authorized repository used for GitOps

DNS name

DNS name required for accessing the application (this can be temporary name)

Workload size

Small, Medium, or Big

Service level

Bronze, Silver, or Gold

Database

None, PostgreSQL PaaS, or Azure SQL

Names, tags, policies, backup profiles, monitoring configuration, and other technical defaults should be derived from these inputs where practical.

Workload Sizes

Size

Worker nodes

CPU per node

Memory per node

Small

2

4 vCPU

8 GB

Medium

3

8 vCPU

16 GB

Big

3

16 vCPU

32 GB

The system pool is separate and always contains two nodes.

Service Levels

Bronze

Database RPO: maximum 24 hours.

Service RTO: maximum 4 hours.

Assumed database backup retention: maximum 2 months.

No RPO applies to Kubernetes local or ephemeral data.

Silver

Database RPO: maximum 24 hours.

Service RTO: maximum 4 hours.

Assumed database backup retention: maximum 2 months.

No RPO applies to Kubernetes local or ephemeral data.

Gold

Database RPO: maximum 15 minutes.

Service RTO: maximum 4 hours.

Database retention remains to be defined.

No RPO applies to Kubernetes local or ephemeral data.

Kubernetes

Deploy Azure Kubernetes Service.

Deploy a two-node system pool.

Deploy a dedicated worker pool based on workload size.

Prevent application workloads from scheduling on system nodes.

Use overlay networking.

Implement default-deny network policies.

Deploy cert-manager.

Deploy External Secrets Operator.

Connect the cluster to central Argo CD.

Back up required Kubernetes configuration and resources.

Apply the selected CIS-aligned baseline.

Collect required audit and operational logs.

Do not treat Kubernetes storage as the system of record for persistent application data.

Application Data

Applications shall use external persistent data services.

PostgreSQL PaaS and Azure SQL are the supported relational database options.

Application teams shall not deploy an in-cluster database under this service.

Application teams shall not rely on node-local data for application recovery.

In-cluster persistent volumes require an exception and a separate backup, RPO, RTO, security, and operational assessment.

Cache and temporary data may exist in the cluster if its loss is acceptable.

Database backups and recovery capability shall correspond to the selected service level.

Workload Placement

Enforcement shall include an approved combination of:

System-pool taints.

Restricted tolerations.

Worker-pool labels.

Node selectors or affinity rules.

Admission policies.

Validation that application workloads cannot run on system nodes.

Networking and Security

Deploy required subnets and NSGs.

Deploy Application Gateway for Containers with WAF.

Deploy Key Vault with a private endpoint.

Configure private DNS.

Implement approved ingress and egress controls.

Explicitly allow required DNS, monitoring, certificate, secrets, GitOps, ingress, and database flows.

Configure Azure PIM for privileged roles.

Capture security and administrative events centrally.

Database

When a database is selected:

It shall be associated with the application and environment.

It shall be the authoritative persistent data store covered by the RPO.

Backup and recovery configuration shall correspond to the service level.

Recovery capability shall be tested.

Monitoring shall flow to the central observability platform.

Access shall follow least privilege.

Private connectivity shall be used where required.

Administrative access shall follow the applicable PIM-controlled model.

Database credentials shall be stored in Key Vault.

Database credentials shall be delivered to workloads using External Secrets Operator.

Relevant CIS and NIS2 controls shall include the database within scope.

Git Repository and Argo CD

Capture and validate the Git repository.

Register the cluster with central Argo CD.

Derive the Argo CD onboarding structure from the application and environment context.

Do not embed repository credentials in templates.

Apply least-privilege Argo CD permissions.

Audit changes deployed through Argo CD.

Use the repository as the authoritative source for application deployment configuration.

Validate that representative applications can be redeployed from Git following cluster reconstruction.

Monitoring

Central monitoring shall cover:

Kubernetes health and capacity.

Application Gateway and WAF.

PostgreSQL PaaS or Azure SQL when selected.

Database backup and restore status.

Kubernetes configuration backup status.

Argo CD synchronization and deployment status.

Relevant Azure activity and security events.

Managed Grafana shall provide application or team-specific dashboards with access based on the application, environment, team, and authorization model.

CIS Compliance

The service shall:

Identify applicable CIS benchmarks and versions.

Automate applicable checks.

Produce assessment evidence.

Document controls that are not applicable.

Document and approve deviations.

Retest after material platform changes.

Assign remediation ownership.

Service Description

The service description shall document:

Service purpose, scope, consumers, and boundaries.

Request inputs.

Workload sizes.

Service levels.

Database-only RPO applicability.

Service RTO.

Stateless Kubernetes workload requirement.

Supported database options.

Unsupported in-cluster persistence.

Security and network architecture.

CIS baseline and exception process.

PIM and access model.

Backup and recovery model.

Monitoring and alerting.

Responsibilities of application teams, platform teams, and RUN.

Incident and escalation processes.

Provisioning, change, upgrade, and decommissioning processes.

Handover to RUN

The handover package shall include:

Approved service description.

Architecture documentation.

Resource and service inventory.

Operational runbooks.

Monitoring dashboards and alerts.

Database backup and restore procedures.

Kubernetes rebuild procedures.

Argo CD resynchronization procedures.

Key Vault and secret-recovery procedures.

PIM access procedures.

Certificate-management procedures.

Database operational procedures.

CIS assessment results.

Security exception register.

Known errors and troubleshooting guidance.

Ownership and responsibility matrix.

Evidence from operational and recovery tests.

Formal operational acceptance.

Scope

In Scope

Generic application, environment, and Git repository context.

Workload-size, service-level, and database selection.

Azure Kubernetes infrastructure template.

Two-node system pool.

Standard worker-pool sizes.

Worker-only application scheduling.

Overlay networking.

Default-deny network policies.

Application Gateway for Containers with WAF.

Subnets, NSGs, and required rules.

Key Vault with private endpoint.

cert-manager.

External Secrets Operator.

Kubernetes configuration backup and restoration.

External PostgreSQL PaaS.

External Azure SQL.

Database backup and recovery.

Database-specific Bronze, Silver, and Gold RPO profiles.

Service-level RTO.

Central Argo CD integration.

Central Log Analytics integration.

Managed Grafana integration.

Azure PIM access.

Applicable CIS implementation and assessment.

Formal service description.

Operational documentation (Internal).

RUN handover and acceptance (Internal).

Out of Scope

Persistent application data stored inside Kubernetes.

In-cluster PostgreSQL, SQL Server, or other databases.

RPO commitments for pod-local data, node-local data, caches, or temporary files.

RPO commitments for Kubernetes resource state that is not stored in Git, Key Vault, infrastructure-as-code, or an approved backup.

Application source-code development.

Application-specific functionality.

Application-specific database schemas.

Application migration.

Non-Azure databases.

Consumer-defined network architecture.

Worker sizes outside Small, Medium, and Big.

Legal determination of NIS2 applicability.

Operation of application code by the platform RUN team unless explicitly agreed.

Expected Deliverables

Deliverable

Completion evidence

Service request definition

Approved request schema

Infrastructure template

Successful repeatable deployment

Workload profiles

Automated validation of Small, Medium, and Big

Kubernetes platform

Cluster health and configuration validation

Workload isolation

Test workload rejected from system nodes

Stateless workload pattern

Reference workload recovers without in-cluster persistent data

Networking

Subnets, NSGs, overlay, DNS, and policies validated

Application Gateway and WAF

Deployment and representative security test

Key Vault integration

Private access and secret synchronization demonstrated

Database options

PostgreSQL PaaS and Azure SQL deployment tests

Database recovery profiles

Recovery settings mapped to service levels

Database recovery testing

Evidence against the applicable RPO and RTO

Kubernetes recovery

Cluster rebuilt from infrastructure-as-code

Application recovery

Representative workload redeployed from Git through Argo CD

Monitoring

Required telemetry available centrally

Grafana

Team-specific dashboard and access demonstrated

PIM

Activation and audit trail demonstrated

CIS baseline

Assessment, evidence, and exceptions documented

Service description

Reviewed and approved

RUN handover

Operational artifacts transferred and accepted

Stakeholders and Responsibilities

Stakeholder

Expected responsibility

Product Owner

Scope, priorities, and feature acceptance

Service Owner

Service definition, levels, lifecycle, and boundaries

Platform Team

Azure templates and resource standards

Platform Team

Cluster design, policies, add-ons, and recovery

Platform Team

Subnets, NSGs, DNS, private connectivity, and ingress

Security Engineering

CIS baseline, WAF, security architecture, and exceptions

Identity and Access Management

PIM, roles, groups, and privileged access

Platform Team (tbd)

Argo CD hosting, onboarding, authorization, and recovery

Platform Team

Log Analytics, Grafana, dashboards, alerts, and access

Database Platform Team

Database patterns, backup, restore, and monitoring

Platform Team

Recovery policies and test procedures

RUN

Operational review, support, access, and acceptance

Application teams

Stateless design, request context, repository content, and application operation

Acceptance Criteria

Given a service request is submitted, when it is validated, then application, environment, Git repository, workload size, service level, and database choice are present.

Given an application requests the service, when its architecture is reviewed, then persistent application data is stored outside Kubernetes.

Given an application writes temporary data inside Kubernetes, when pods or the cluster are recreated, then loss of that data does not violate the application’s recovery requirements.

Given a database is selected, when the service is provisioned, then the database receives the backup and recovery profile associated with the selected service level.

Given no database is selected, when the service is provisioned, then no application-data RPO is represented as part of the platform service.

Small provisions 2 worker nodes with 4 vCPU and 8 GB per node.

Medium provisions 3 worker nodes with 8 vCPU and 16 GB per node.

Big provisions 3 worker nodes with 16 vCPU and 32 GB per node.

Every cluster has a separate two-node system pool.

Application workloads cannot schedule on system nodes.

Overlay networking is enabled.

Default-deny network policies are enforced.

Application Gateway is deployed with WAF enabled.

Key Vault uses private connectivity.

External Secrets Operator synchronizes an authorized secret.

cert-manager successfully processes a representative certificate request.

PostgreSQL PaaS and Azure SQL can each be selected independently.

Database recovery testing demonstrates RPO

A representative cluster can be recreated through the approved infrastructure automation.

A representative workload can be restored from its Git repository through central Argo CD.

Kubernetes, Application Gateway, WAF, backup, Argo CD, and database telemetry is centrally available.

The applicable CIS benchmarks and versions are identified and assessed.

A complete service description explicitly documents the external-data and database-only RPO assumptions.

RUN receives and validates platform reconstruction, application redeployment, database recovery, access, monitoring, incident, and escalation procedures.

The feature is not complete until RUN formally accepts the service.

Dependencies and Constraints

Central Argo CD must provide a recoverable shared service.

Git repositories must be available during application recovery.

Infrastructure templates must be version controlled and recoverable.

Key Vault must remain the authoritative source for secrets.

Managed database services must support the selected RPO.

Network connectivity and private DNS must be available between workloads and databases.

Central Log Analytics and Managed Grafana must support the required telemetry.

PIM roles and eligible groups must be defined.

CIS benchmark scope and versions must be approved.

RUN acceptance criteria must be agreed.

The meaning of the two-month maximum must still be confirmed.

Risks and Mitigations

Risk

Mitigation

Application stores authoritative data inside Kubernetes

Enforce architecture review, policy controls, documentation, and exception handling

Application assumes Kubernetes backup protects its data

Explicitly document that RPO applies only to the external database

Git is unavailable during recovery

Define availability, backup, and recovery requirements for the Git platform

Argo CD is unavailable during recovery

Establish backup, recovery, and break-glass procedures for central Argo CD

Infrastructure code does not reproduce the environment

Perform periodic clean-environment rebuild tests

Database meets backup interval but not actual recovery objectives

Conduct timed restore and application validation tests

Kubernetes configuration exists outside Git

Detect drift and prevent unmanaged production changes

Key Vault becomes unavailable during recovery

Define Key Vault resilience, recovery, and access procedures

Bronze and Silver are indistinguishable

Define additional service characteristics

Backup requirement is interpreted incorrectly

Confirm whether it is minimum or maximum database backup retention

Default deny blocks database or platform traffic

Maintain tested standard network-policy exceptions

RUN receives incomplete recovery procedures

Demonstrate end-to-end recovery before operational acceptance

Assumptions

Kubernetes refers to Azure Kubernetes Service.

Persistent application data is stored outside the Kubernetes cluster.

Kubernetes application workloads are stateless or can be fully reconstructed from external authoritative sources.

PostgreSQL PaaS or Azure SQL is the authoritative data store when a database is selected.

RPO commitments apply only to the selected database.

When no database is selected, the service does not provide an application-data RPO.

Kubernetes local storage, node disks, temporary storage, caches, and pod-local data are not covered by an RPO.

Kubernetes persistent volumes are not part of the standard service pattern.

Infrastructure-as-code is the authoritative source for platform infrastructure.

Git is the authoritative source for application deployment configuration.

Azure Key Vault is the authoritative source for application secrets.

Kubernetes configuration backup supports operational recovery but does not define the application-data RPO.

The maximum four-hour RTO covers restoration of the operational service, including platform availability, application redeployment, secret synchronization, connectivity, and database accessibility.

Bronze and Silver database RPO is maximum 24 hours.

Gold database RPO is maximum 15 minutes.

“Maximum 15 days” refers to database backup retention for Bronze and Silver, subject to confirmation.

Workload sizes apply only to the worker pool.

The system pool always consists of two nodes.

RUN becomes responsible only for platform operations defined in the approved service description.

Application teams remain responsible for application code, application architecture, and compliance with the stateless workload requirement.

Application-level functional is outside the scope of RTO and RPO 

Deliverables

Service request schema.

Application and environment context model.

Git repository validation and onboarding model.

Stateless application design requirements.

External data-storage policy.

Reusable infrastructure template.

AKS cluster module.

Worker-size profiles.

Network and security module.

Application Gateway and WAF implementation.

Key Vault and private-endpoint implementation.

cert-manager implementation.

External Secrets Operator implementation.

Kubernetes configuration backup and recovery implementation.

PostgreSQL PaaS option.

Azure SQL option.

Database service-level backup and recovery profiles.

Central Argo CD onboarding and recovery procedures.

Log Analytics integration.

Managed Grafana dashboards and access model.

Azure PIM role and group pattern.

CIS baseline and assessment process.

Formal service description.

Service catalogue and request-process definition.

Operational architecture documentation.

RUN runbooks.

Platform rebuild procedure.

Application redeployment procedure.

Database backup and restore procedures.

Monitoring and alerting documentation.

Incident and escalation procedures.

Known-error and troubleshooting information.

Operational-readiness evidence.

RUN handover package.

Formal RUN acceptance.

Open Questions

