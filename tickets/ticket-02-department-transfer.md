# Ticket 02 — Department Transfer

## Ticket Information

| Field | Details |
| Ticket ID | LAB-002 |
| Category | Access Modification |
| Priority | Medium |
| Status | Closed |
| Requester | Human Resources |
| Assigned Technician | Shaaf Chauhan |
| User | John Smith |
| Environment | Microsoft Entra ID and Microsoft 365 |
| Completion Date | 2026-07-20 |

## Business Scenario

Human Resources notified IT that John Smith transferred from the Sales department to the Finance department.

The user's previous Sales access needed to be removed, and the approved Finance access needed to be granted. Baseline employee access, Microsoft 365 access, and MFA requirements were expected to remain unchanged.

## Scope

The following changes were included:

- Review the user's existing security-group memberships.
- Remove obsolete Sales access.
- Add the approved Finance access.
- Preserve baseline access that remained applicable.
- Verify that the user no longer retained access associated with the former department.
- Document the least-privilege reasoning for the change.

## Pre-Change Access

Before the transfer, the user had the following relevant memberships:

- `SG-All-Employees`
- `SG-Sales`
- `SG-M365-Standard-License`
- `SG-MFA-Required`

## Actions Performed

1. Reviewed John Smith's existing group memberships.
2. Confirmed the department-transfer request.
3. Removed John Smith from:
   - `SG-Sales`
4. Added John Smith to:
   - `SG-Finance`
5. Preserved the following memberships because they were still required:
   - `SG-All-Employees`
   - `SG-M365-Standard-License`
   - `SG-MFA-Required`
6. Reviewed the final membership list for obsolete or duplicate access.

## Post-Change Access

After the transfer, the user had the following relevant memberships:

- `SG-All-Employees`
- `SG-Finance`
- `SG-M365-Standard-License`
- `SG-MFA-Required`

The user was no longer a member of `SG-Sales`.

## Security and Least-Privilege Rationale

The former Sales membership was removed because the user no longer had a business requirement for Sales resources.

Granting Finance access without removing Sales access would create access accumulation, sometimes called privilege or entitlement creep. Removing outdated access reduces the possibility of unauthorized access to departmental files, applications, or collaboration resources.

Baseline employee, licensing, and MFA-related memberships were retained because those requirements continued after the transfer.

## Validation Performed

The following checks were completed:

- Confirmed that `SG-Sales` no longer appeared in the user's memberships.
- Confirmed that `SG-Finance` appeared in the user's memberships.
- Confirmed that baseline employee access remained assigned.
- Confirmed that the Microsoft 365 license remained assigned.
- Confirmed that no administrative role was introduced.
- Compared the before-and-after membership evidence.

## User Communication

The user was informed that:

- Their department-related access had been updated.
- Access to former Sales resources might stop after group membership and token changes propagated.
- They should sign out and sign back in if the new access did not appear immediately.
- Any additional Finance access would require manager or resource-owner approval.

## Evidence

- [Group memberships before transfer](../screenshots/05-transfer-before.png)
- [Group memberships after transfer](../screenshots/06-transfer-after.png)

## Closure Notes

The department-transfer request was completed successfully. Obsolete Sales access was removed, approved Finance access was granted, and the user's baseline Microsoft 365 and security requirements were preserved.

The ticket was closed after the final group memberships were verified.