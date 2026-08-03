# Microsoft Entra ID & Microsoft 365 Support Ticket Lab

A hands-on identity and access management lab that simulates common **MSP / IT Support / Service Desk** workflows in Microsoft Entra ID and Microsoft 365.

This project documents the lifecycle of a test employee, **John Smith**, through three realistic support scenarios: **new-hire onboarding, department transfer, and employee offboarding**. The lab emphasizes secure account administration, role-based group access, MFA, least privilege, verification, ticket documentation, and basic Microsoft Graph PowerShell automation.

> **Lab scope:** This is a portfolio lab built with test identities and a Microsoft 365 tenant. It is intended to demonstrate support-engineering workflow and documentation, not a production deployment.

## Project Objectives

The lab was designed to demonstrate the ability to:

- Administer user identities in **Microsoft Entra ID**.
- Assign and verify a **Microsoft 365 Business Standard** license.
- Manage access through Entra security groups rather than one-off permissions.
- Configure and document **MFA enrollment** using Microsoft Authenticator and Entra Security Defaults.
- Apply **least-privilege** principles during department transfers.
- Securely offboard a user by blocking sign-in, revoking sessions, and removing unnecessary access.
- Use **Microsoft Graph PowerShell** to perform a repeatable group-membership reporting task.
- Record changes in ticket-style documentation with validation, user communication, and closure notes.

## Lab Workflow

```mermaid
flowchart LR
    HR[HR / Business Request] --> T[Support Ticket]
    T --> E[Microsoft Entra ID]

    E --> O[New-Hire Onboarding]
    E --> M[Department Transfer]
    E --> X[Employee Offboarding]

    O --> U[Create User]
    U --> L[Assign M365 Business Standard]
    L --> G1[Assign Approved Security Groups]
    G1 --> MFA[MFA / Security Info Enrollment]
    MFA --> V1[Validate and Close Ticket]

    M --> R[Review Existing Memberships]
    R --> RS[Remove SG-Sales]
    RS --> AF[Add SG-Finance]
    AF --> V2[Validate Least-Privilege Access]

    X --> B[Block Sign-In]
    B --> S[Revoke Active Sessions]
    S --> RG[Remove Unneeded Groups]
    RG --> D[Document Mailbox / Data Handling]
    D --> V3[Validate and Close Ticket]

    E --> PS[Microsoft Graph PowerShell]
    PS --> CSV[Export Direct Group Membership to CSV]
```

## Support Scenarios

### 1. New-Hire Onboarding

The onboarding ticket simulates an HR request to provision John Smith with the access required for a new employee. The workflow includes creating the Entra ID account, assigning Microsoft 365 Business Standard, adding approved security-group memberships, providing MFA enrollment instructions, and validating the final configuration before ticket closure.

Initial group assignments include:

- `SG-All-Employees`
- `SG-Sales`
- `SG-M365-Standard-License`
- `SG-MFA-Required`

The ticket also documents a device-access checklist, temporary-password handling, initial sign-in guidance, and the decision not to assign administrative privileges without separate approval.

**Ticket:** [ticket-01-new-hire-onboarding.md](tickets/ticket-01-new-hire-onboarding.md)

### 2. Department Transfer

The department-transfer ticket simulates John Smith moving from **Sales to Finance**. Rather than simply adding new access, the workflow first reviews existing entitlements and removes access that no longer has a business justification.

Key changes:

- Removed `SG-Sales`.
- Added `SG-Finance`.
- Retained baseline employee, Microsoft 365, and MFA-related memberships.
- Verified the final membership list for obsolete or duplicate access.

This scenario demonstrates how least privilege helps prevent **entitlement creep** when employees change roles.

**Ticket:** [ticket-02-department-transfer.md](tickets/ticket-02-department-transfer.md)

### 3. Employee Offboarding

The offboarding ticket treats termination as an **access-revocation and data-governance process**, not immediate account deletion.

The workflow includes:

- Blocking the user from signing in.
- Revoking active Microsoft 365 sessions.
- Reviewing and removing unnecessary security-group access.
- Confirming that no privileged directory role remains assigned.
- Preserving the account temporarily rather than immediately deleting it.

**Ticket:** [ticket-03-employee-offboarding.md](tickets/ticket-03-employee-offboarding.md)

## PowerShell Automation

[`Export-GroupMembership.ps1`](scripts/Export-GroupMembership.ps1) connects to Microsoft Graph and exports the **direct user members** of a specified Entra ID group to CSV.

The script:

- Accepts a group display name and optional output path.
- Uses read-only delegated Microsoft Graph permissions:
  - `GroupMember.Read.All`
  - `User.ReadBasic.All`
- Validates that exactly one matching group is found.
- Retrieves direct user members.
- Exports the group name, group ID, member display name, UPN, email address, user ID, and UTC export timestamp.
- Creates the output directory when necessary.
- Produces a header-only CSV if the group contains no direct user members.
- Uses error handling and disconnects from Microsoft Graph when finished.

### Example

```powershell
# Install Microsoft Graph PowerShell if it is not already installed.
Install-Module Microsoft.Graph -Scope CurrentUser

# Run the export.
.\scripts\Export-GroupMembership.ps1 `
    -GroupName "SG-Finance" `
    -OutputPath ".\SG-Finance-Members.csv"
```

The script intentionally performs a **read-only reporting task**, making it a low-risk example of using automation to support repeatable administrative work.

## Evidence

The `screenshots/` directory contains evidence captured from the lab environment:

| # | Evidence | File |
|---|---|---|
| 1 | Entra tenant overview | [01-entra-tenant-overview.png](screenshots/01-entra-tenant-overview.png) |
| 2 | John Smith account and Microsoft 365 license | [02-john-smith-user-license.png](screenshots/02-john-smith-user-license.png) |
| 3 | Group memberships before department transfer | [03-john-smith-group-membership-before-transfer.png](screenshots/03-john-smith-group-membership-before-transfer.png) |
| 4 | Group memberships after department transfer | [04-john-smith-group-membership-after-transfer.png](screenshots/04-john-smith-group-membership-after-transfer.png) |
| 5 | MFA / security-info evidence | [05-john-smith-mfa-security-info.png](screenshots/05-john-smith-mfa-security-info.png) |
| 6 | Account disabled and sessions revoked | [06-john-smith-account-disabled-and-sessions-revoked.png](screenshots/06-john-smith-account-disabled-and-sessions-revoked.png) |
| 7 | Successful PowerShell group-membership export | [07-export-group-membership-script-output.png](screenshots/07-export-group-membership-script-output.png) |

## Repository Structure

```text
entra-m365-support-ticket-lab/
├── README.md
├── LICENSE
├── .gitignore
├── diagrams/
├── screenshots/
│   ├── 01-entra-tenant-overview.png
│   ├── 02-john-smith-user-license.png
│   ├── 03-john-smith-group-membership-before-transfer.png
│   ├── 04-john-smith-group-membership-after-transfer.png
│   ├── 05-john-smith-mfa-security-info.png
│   ├── 06-john-smith-account-disabled-and-sessions-revoked.png
│   └── 07-export-group-membership-script-output.png
├── scripts/
│   ├── Export-GroupMembership.ps1
└── tickets/
    ├── ticket-01-new-hire-onboarding.md
    ├── ticket-02-department-transfer.md
    └── ticket-03-employee-offboarding.md
```

## Technologies and Concepts

**Platforms and tools:** Microsoft Entra ID, Microsoft 365 Admin Center, Microsoft 365 Business Standard, Microsoft Graph PowerShell SDK, PowerShell, Git, and GitHub.

**Concepts practiced:** identity lifecycle management, license administration, security groups, MFA, Security Defaults, least privilege, entitlement review, session revocation, offboarding controls, data-retention considerations, ticket documentation, validation, and read-only administrative automation.

## Security Principles Demonstrated

This lab follows several operational security principles that are important in MSP and support environments:

- **Grant only required access.** Department access is assigned according to the user's current job function.
- **Remove stale access.** Transfers include removal of previous departmental access rather than only adding new permissions.
- **Use MFA for account protection.** MFA enrollment is treated as part of onboarding, not an optional follow-up task.
- **Verify before closure.** Tickets document validation of account state, licensing, memberships, MFA evidence, or offboarding controls as applicable.
- **Separate access revocation from deletion.** Offboarding blocks authentication and removes access while preserving the account long enough for mailbox, file, retention, and audit requirements to be addressed.
- **Automate cautiously.** The PowerShell example uses read-only permissions and performs reporting rather than destructive changes.

## Scope and Limitations

This project intentionally focuses on entry-level to junior support-engineering workflows. It does **not** attempt to implement a full production Microsoft 365 environment, full Intune device management, advanced Conditional Access policies, complex automation, or a simulated enterprise device fleet.

Mailbox conversion, forwarding, manager delegation, and organizational data-retention actions are documented as production considerations but are not completed due to Microsoft Entra trial restraints. 

## What I Learned

The project reinforced that identity administration is more than creating and deleting accounts. A support technician must understand the business request, make the minimum necessary change, verify the result, document what was done, communicate clearly with the requester or user, and preserve security throughout the employee lifecycle.

It also demonstrated how PowerShell and Microsoft Graph can make repetitive administrative tasks more consistent while still following least-privilege and change-control principles.

---

**Repository:** https://github.com/schauh08/entra-m365-support-ticket-lab
