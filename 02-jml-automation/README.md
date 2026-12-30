# Lab 2: Joiner, Mover, Leaver Automation

User lifecycle automation in a Microsoft Entra ID lab tenant with test users, using Microsoft Graph PowerShell.

**Full write-up with screenshots:** [JML-Lab-Portfolio.pdf](JML-Lab-Portfolio.pdf)  
**Script:** [jml.ps1](jml.ps1)

## What I did
- Joiner: created a user and added access through a department group
- Mover: updated job details, added new access and removed old access
- Leaver: disabled the account, revoked sessions and removed group access
- Verified the block in sign-in logs (error 50057) and reviewed audit logs

## How to run
Create the groups `Lab-<Department>`, connect with `Connect-MgGraph`, then run:

```powershell
.\jml.ps1 -Action Joiner -UserPrincipalName user@yourtenant.onmicrosoft.com -DisplayName "Test User" -Department Finance -JobTitle Analyst
.\jml.ps1 -Action Mover  -UserPrincipalName user@yourtenant.onmicrosoft.com -Department IT -JobTitle "IT Support Analyst"
.\jml.ps1 -Action Leaver -UserPrincipalName user@yourtenant.onmicrosoft.com
```

## Limits
Lab script only. It manages `Lab-` groups, not licenses, app assignments or admin roles. No passwords are stored in the code.
