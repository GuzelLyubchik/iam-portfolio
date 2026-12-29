# Lab 1: SSO and Token Federation with Microsoft Entra ID

SAML 2.0 single sign-on and an OpenID Connect app, built and tested in a lab tenant with test users.

**Full write-up with screenshots:** [SSO-Lab-Portfolio.pdf](SSO-Lab-Portfolio.pdf)

## What I did
- Configured SAML SSO with the Microsoft Entra SAML Toolkit
- Confirmed an unassigned user is blocked (AADSTS50105)
- Registered a single-tenant app and used the authorization code flow with PKCE
- Tested Microsoft Graph in Postman: 200, 401 and 403
- Decoded ID and access token claims and scopes with PowerShell

## Tools
Microsoft Entra ID, Microsoft Graph, Postman, PowerShell, SAML 2.0, OAuth 2.0, OpenID Connect

## Troubleshooting
| Problem | Fix |
|---|---|
| Token request timed out with external browser sign-in | Signed in inside Postman |
| AADSTS7000215, invalid client secret | Used a correct client secret value |

## Security note
IDs, domain names, IP address and location are covered. Client secrets and tokens are not shown.
