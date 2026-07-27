# Ticket 01 — New-Hire Onboarding

## Ticket Information

| Field | Details |
| Ticket ID | LAB-001 |
| Category | Identity and Access Management |
| Priority | Medium |
| Status | Closed |
| Requester | Human Resources |
| Assigned Technician | Shaaf Chauhan |
| User | John Smith |
| Environment | Microsoft Entra ID and Microsoft 365 |
| Completion Date | 2026-07-27 |

## Business Scenario

Human Resources requested the creation of a Microsoft 365 account for John Smith as part of the new-hire onboarding process. 

The user required a Microsoft 365 Business Standard license, baseline employee access, department-specific access, and instructions for registering Microsoft Authenticator.

## Scope

The following work was included:

- Create the user account in Microsoft Entra ID.
- Assign the appropriate Microsoft 365 license.
- Add the user to approved security groups.
- Confirm the user was included in the organization's MFA requirements.
- Provide initial sign-in and MFA-enrollment instructions.
- Document the expected device-access requirements.

## Actions Performed

1. Created the Microsoft Entra ID user account for John Smith.
2. Confirmed the user's display name and user principal name.
3. Assigned the Microsoft 365 Business Standard license.
4. Added the user to the following approved groups:
   - `SG-All-Employees`
   - `SG-Sales`
   - `SG-M365-Standard-License`
   - `SG-MFA-Required`
5. Confirmed that Microsoft Entra security defaults were enabled for the tenant.
6. Provided instructions for registering Microsoft Authenticator through:
   `https://mysignins.microsoft.com/security-info`
7. Documented that the user should not receive an administrative role unless separately approved.

## Security and Least-Privilege Rationale

Access was assigned through role-based security groups rather than individual resource permissions. This makes access easier to audit, modify, and remove during future department transfers or offboarding.

The user received only the groups and license required for the assigned job function. No administrative role or unnecessary privileged access was assigned.

MFA enrollment was included to reduce the risk of account compromise.

## Device-Access Checklist

- [x] User account created
- [x] Microsoft 365 license assigned
- [x] Required groups assigned
- [x] MFA enrollment instructions provided
- [x] Initial sign-in requirements documented
- [x] No administrative privileges assigned
- [x] User instructed to change the temporary password
- [x] User instructed not to approve unexpected MFA requests

## Validation Performed

The following items were verified before closing the ticket:

- The user account appeared in Microsoft Entra ID.
- Sign-in was enabled.
- The Microsoft 365 Business Standard license appeared under the user's licenses.
- The expected group memberships appeared on the user account.
- The user could access the Security Info registration page.
- The authentication method or MFA registration evidence was documented.
- No unnecessary administrative roles were assigned.

## User Communication

The user was provided with:

- Their Microsoft 365 username.
- Temporary-password instructions.
- Instructions to change the password during initial sign-in.
- Microsoft Authenticator enrollment instructions.
- Guidance to contact support if registration or sign-in failed.

The temporary password should be delivered through an approved secure channel and should not be included in the ticket.

## Evidence

- [User and license assignment](../screenshots/02-user-license-assignment.png)
- [Initial group memberships](../screenshots/03-onboarding-group-memberships.png)
- [MFA registration evidence](../screenshots/04-mfa-registration.png)

## Closure Notes

The onboarding request was completed successfully. The user account was created, the required Microsoft 365 license and security groups were assigned, and MFA-enrollment instructions were provided.

The ticket was closed after the account configuration and assigned access were verified.