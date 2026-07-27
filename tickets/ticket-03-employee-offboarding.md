# Ticket 03 — Employee Offboarding

## Ticket Information

| Field | Details |
|---|---|
| Ticket ID | LAB-003 |
| Category | Account Termination / Security |
| Priority | High |
| Status | Closed |
| Requester | Human Resources / User's Manager |
| Assigned Technician | Your Name |
| User | John Smith |
| Environment | Microsoft Entra ID and Microsoft 365 |
| Completion Date | YYYY-MM-DD |

## Business Scenario

Human Resources notified IT that John Smith was no longer employed by the organization and requested that access be revoked.

The account needed to be disabled, active sessions revoked, unnecessary group access removed, and mailbox/data-handling requirements documented.

## Scope

The following work was included:

- Block the user from signing in.
- Revoke active Microsoft 365 sessions.
- Review and remove unnecessary group memberships.
- Confirm that no privileged role remained assigned.
- Document mailbox and organizational-data handling.
- Preserve the account temporarily in accordance with retention requirements.
- Record validation and closure evidence.

## Actions Performed

1. Verified the offboarding request and identified the correct user account.
2. Disabled or blocked sign-in for John Smith.
3. Revoked the user's active sign-in sessions.
4. Reviewed the user's Microsoft Entra ID group memberships.
5. Removed department-specific and access-related memberships, including:
   - `SG-Finance`
   - `SG-VPN-Users`, if assigned
   - Other groups that were no longer required
6. Confirmed that the user did not retain an administrative directory role.
7. Documented the required mailbox and data-retention actions.
8. Preserved the account rather than immediately deleting it.

## Security and Least-Privilege Rationale

Disabling sign-in prevents new authentication attempts, while revoking sessions invalidates existing authentication sessions and reduces the risk that an already signed-in device can continue accessing company resources.

Departmental, remote-access, and privileged memberships should be removed because the former employee no longer has a valid business requirement for those resources.

The account was not immediately deleted because offboarding may require mailbox preservation, legal retention, manager access, audit review, or recovery of organizational data.

## Mailbox and Data-Handling Plan

In a production environment, the following actions would be completed according to company policy and management approval:

- Determine whether the mailbox must be retained.
- Convert the mailbox to a shared mailbox when appropriate.
- Grant mailbox access only to an approved manager or delegate.
- Configure forwarding only with documented authorization.
- Review OneDrive and other organizational files for reassignment.
- Preserve data according to legal, contractual, and organizational retention requirements.
- Remove or reassign the Microsoft 365 license only after mailbox and data requirements have been addressed.
- Record who approved access to the former employee's data.

No production mailbox deletion or forwarding was performed in this lab unless specifically shown in the evidence.

## Validation Performed

The following checks were completed:

- Confirmed that the account showed sign-in as blocked or disabled.
- Confirmed that session revocation completed successfully.
- Confirmed that department-specific access was removed.
- Confirmed that no privileged group or directory role remained.
- Confirmed that the account was retained rather than immediately deleted.
- Documented the mailbox and data-handling plan.
- Recorded screenshots of the security actions.

## User and Requester Communication

Human Resources or the requesting manager was informed that:

- The account had been blocked from signing in.
- Existing sessions had been revoked.
- Access-group removal had been completed or documented.
- Mailbox and file handling would follow the organization's retention and approval procedures.
- Any request for access to the former employee's mailbox or files required authorization.

No password or sensitive authentication information was included in the ticket.

## Evidence

- [Account disabled](../screenshots/07-offboarding-account-disabled.png)
- [Sessions revoked](../screenshots/08-offboarding-session-revoked.png)

## Closure Notes

The user's sign-in was blocked, active sessions were revoked, and unnecessary access was removed or reviewed. Mailbox and organizational-data handling requirements were documented for the appropriate retention and delegation process.

The ticket was closed after the account status and session-revocation actions were verified.