<#
.SYNOPSIS
Exports the direct user members of a Microsoft Entra ID group to CSV.

.DESCRIPTION
Connects to Microsoft Graph, locates a group by its display name,
retrieves all direct user members, and exports their basic account
information to a CSV file.

.PARAMETER GroupName
The exact display name of the Microsoft Entra ID group.

.PARAMETER OutputPath
The destination path for the CSV file.

.EXAMPLE
.\Export-GroupMembership.ps1 `
    -GroupName "SG-Sales" `
    -OutputPath ".\SG-Sales-Members.csv"
#>

[CmdletBinding()]
param (
    [Parameter(Mandatory = $true)]
    [ValidateNotNullOrEmpty()]
    [string]$GroupName,

    [Parameter(Mandatory = $false)]
    [ValidateNotNullOrEmpty()]
    [string]$OutputPath = "$PSScriptRoot\GroupMembership.csv"
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

try {

    # Verify that Microsoft Graph PowerShell is installed.
    if (-not (Get-Module -ListAvailable -Name Microsoft.Graph.Authentication)) {
        throw "Microsoft Graph PowerShell is not installed. Run: Install-Module Microsoft.Graph -Scope CurrentUser"
    }

    Import-Module Microsoft.Graph.Authentication
    Import-Module Microsoft.Graph.Groups

    Write-Host "Connecting to Microsoft Graph..."

    # Connect using read-only delegated permissions.
    Connect-MgGraph `
        -Scopes "GroupMember.Read.All", "User.ReadBasic.All" `
        -NoWelcome

    # Escape apostrophes in group names for the Graph filter.
    $escapedGroupName = $GroupName.Replace("'", "''")

    Write-Host "Searching for group: $GroupName"

    $groups = @(
        Get-MgGroup `
            -Filter "displayName eq '$escapedGroupName'" `
            -Property "Id", "DisplayName" `
            -All
    )

    # Make sure a matching group exists.
    if ($groups.Count -eq 0) {
        throw "No group was found with the display name '$GroupName'."
    }

    # Prevent exporting the wrong group if duplicate names exist.
    if ($groups.Count -gt 1) {
        $matchingIds = $groups.Id -join ", "
        throw "Multiple groups have the name '$GroupName'. Matching IDs: $matchingIds"
    }

    $group = $groups[0]

    Write-Host "Retrieving direct user members..."

    $members = @(
        Get-MgGroupMemberAsUser `
            -GroupId $group.Id `
            -Property "Id", "DisplayName", "UserPrincipalName", "Mail" `
            -All
    )

    $exportDate = (Get-Date).ToUniversalTime().ToString("o")

    # Build the records that will be exported to CSV.
    $results = @(
        foreach ($member in $members) {

            [PSCustomObject]@{
                GroupName         = $group.DisplayName
                GroupId           = $group.Id
                MemberDisplayName = $member.DisplayName
                UserPrincipalName = $member.UserPrincipalName
                EmailAddress      = $member.Mail
                UserId            = $member.Id
                ExportedAtUtc     = $exportDate
            }
        }
    )

    # Create the output directory if necessary.
    $outputDirectory = Split-Path -Path $OutputPath -Parent

    if (
        -not [string]::IsNullOrWhiteSpace($outputDirectory) -and
        -not (Test-Path -Path $outputDirectory)
    ) {
        New-Item `
            -Path $outputDirectory `
            -ItemType Directory `
            -Force | Out-Null
    }

    # Export group members.
    if ($results.Count -gt 0) {

        $results |
            Sort-Object MemberDisplayName |
            Export-Csv `
                -Path $OutputPath `
                -NoTypeInformation `
                -Encoding utf8
    }
    else {

        # Create a header-only CSV if the group has no direct user members.
        $emptyRecord = [PSCustomObject]@{
            GroupName         = $null
            GroupId           = $null
            MemberDisplayName = $null
            UserPrincipalName = $null
            EmailAddress      = $null
            UserId            = $null
            ExportedAtUtc     = $null
        }

        $header = ($emptyRecord | ConvertTo-Csv -NoTypeInformation)[0]

        Set-Content `
            -Path $OutputPath `
            -Value $header `
            -Encoding utf8
    }

    Write-Host ""
    Write-Host "Export completed successfully."
    Write-Host "Group: $($group.DisplayName)"
    Write-Host "Direct user members exported: $($results.Count)"
    Write-Host "CSV path: $OutputPath"
}
catch {

    Write-Error "Group membership export failed: $($_.Exception.Message)"
    exit 1
}
finally {

    Disconnect-MgGraph -ErrorAction SilentlyContinue | Out-Null
}