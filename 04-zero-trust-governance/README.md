# Lab 4: Zero Trust and Identity Governance

MFA with Conditional Access, just-in-time admin access, access requests with approval, and access reviews. Built in a Microsoft Entra ID lab tenant with test users and a P2 trial.

**Full write-up with screenshots:** [Zero-Trust-Lab-Portfolio.pdf](Zero-Trust-Lab-Portfolio.pdf)

## What I did
- Required MFA for test users with Conditional Access, report-only first, then on
- Added an MFA policy for the Global Administrator role
- Made a user eligible for User Administrator in PIM and activated the role for one hour
- Created an access package with justification, approval and 30-day expiry
- Ran an access review, denied one member and confirmed the removal
- Checked sign-in logs and the PIM audit

## Lab limits
One admin account acted as both approver and reviewer. A production setup should separate these duties and keep emergency access accounts.
