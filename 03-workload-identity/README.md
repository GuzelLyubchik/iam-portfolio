# Lab 3: Workload Identity with a Certificate

A script signs in to Microsoft Graph as its own application, with a certificate and one read-only permission. Built in a Microsoft Entra ID lab tenant with test users.

**Full write-up with screenshots:** [Workload-Lab-Portfolio.pdf](Workload-Lab-Portfolio.pdf)

## What I did
- Created a certificate with a non-exportable private key and uploaded only the public part
- Granted the application permission `User.Read.All` with admin consent
- Signed in app-only and read users
- Confirmed that updating a user is denied (403)
- Reviewed service principal sign-in logs and audit logs

## Sign-in command

```powershell
Connect-MgGraph -ClientId "<client-id>" -TenantId "<tenant-id>" -CertificateThumbprint "<thumbprint>"
```

## Security note
No client secrets, private keys or certificate files are stored in this repository.
