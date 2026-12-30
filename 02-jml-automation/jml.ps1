# Joiner, Mover, Leaver lab for Microsoft Entra ID (Microsoft Graph PowerShell)
# Run Connect-MgGraph first. Groups named Lab-<Department> must already exist.
param(
    [Parameter(Mandatory)][ValidateSet('Joiner','Mover','Leaver')][string]$Action,
    [Parameter(Mandatory)][string]$UserPrincipalName,
    [string]$DisplayName,
    [string]$Department,
    [string]$JobTitle
)
$ErrorActionPreference = 'Stop'   # stop at the first error

# Find the group for a department
function Get-LabGroup([string]$Name) {
    $group = Get-MgGroup -Filter "displayName eq 'Lab-$Name'"
    if (-not $group) { throw "Group Lab-$Name was not found." }
    $group
}

# Remove the user from all Lab- groups
function Remove-LabAccess([string]$UserId) {
    Get-MgUserMemberOf -UserId $UserId -All |
        Where-Object { $_.AdditionalProperties.displayName -like 'Lab-*' } |
        ForEach-Object {
            Remove-MgGroupMemberByRef -GroupId $_.Id -DirectoryObjectId $UserId
            Write-Host "Removed from $($_.AdditionalProperties.displayName)"
        }
}

if ($Action -eq 'Joiner') {
    if (-not ($DisplayName -and $Department -and $JobTitle)) { throw 'Joiner needs DisplayName, Department and JobTitle.' }
    $group  = Get-LabGroup $Department      # check the group before creating the user
    $secure = Read-Host 'Temporary password' -AsSecureString
    $plain  = [System.Net.NetworkCredential]::new('', $secure).Password
    $user = New-MgUser -DisplayName $DisplayName -UserPrincipalName $UserPrincipalName `
        -MailNickname $UserPrincipalName.Split('@')[0] -Department $Department -JobTitle $JobTitle `
        -AccountEnabled -PasswordProfile @{ Password = $plain; ForceChangePasswordNextSignIn = $true }
    New-MgGroupMember -GroupId $group.Id -DirectoryObjectId $user.Id
    Write-Host "Joiner done: $DisplayName added to Lab-$Department"
}

if ($Action -eq 'Mover') {
    if (-not ($Department -and $JobTitle)) { throw 'Mover needs Department and JobTitle.' }
    $group = Get-LabGroup $Department
    $user  = Get-MgUser -UserId $UserPrincipalName
    Update-MgUser -UserId $user.Id -Department $Department -JobTitle $JobTitle
    Remove-LabAccess $user.Id               # old access first
    New-MgGroupMember -GroupId $group.Id -DirectoryObjectId $user.Id
    Write-Host "Mover done: now in Lab-$Department"
}

if ($Action -eq 'Leaver') {
    $user = Get-MgUser -UserId $UserPrincipalName
    Update-MgUser -UserId $user.Id -AccountEnabled:$false
    Revoke-MgUserSignInSession -UserId $user.Id | Out-Null
    Remove-LabAccess $user.Id
    Write-Host 'Leaver done: account disabled, sessions revoked, access removed'
}
