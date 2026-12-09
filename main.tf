<#
 Weekly Defender for Cloud report: CIS Azure Foundations v1.4.0
 Auth: system-assigned managed identity
 Query: Azure Resource Graph REST API (no Az.ResourceGraph module)
 Mail: Azure Communication Services Email REST API
#>

$ErrorActionPreference = 'Stop'
$ScriptAuthor = 'Venkatesh'

# ---- Config ----
$CommunicationEndpoint = 'https://<hostName-from-communication-services>'.TrimEnd('/')
$FromAddress           = 'DoNotReply@notification.tennet.cloud'
$To                    = @('venkatesh.devireddy@capgemini.com')

# ---- Helpers ----
function HtmlEncode { param($Text) [System.Net.WebUtility]::HtmlEncode([string]$Text) }

function Get-PlainToken {
  param([string]$ResourceUrl)
  $t = (Get-AzAccessToken -ResourceUrl $ResourceUrl).Token
  if ($t -is [securestring]) { $t = $t | ConvertFrom-SecureString -AsPlainText }
  $t
}

function Send-AcsEmail {
  param(
    [string]$CommunicationEndpoint, [string]$FromAddress, [string[]]$To,
    [string]$Subject, [string]$HtmlBody, [string]$AttachmentPath
  )
  $token = Get-PlainToken -ResourceUrl 'https://communication.azure.com'
  $msg = @{
    senderAddress = $FromAddress
    recipients    = @{ to = @($To | ForEach-Object { @{ address = $_ } }) }
    content       = @{ subject = $Subject; html = $HtmlBody }
  }
  if ($AttachmentPath) {
    $msg.attachments = @(@{
      name            = (Split-Path $AttachmentPath -Leaf)
      contentType     = 'text/csv'
      contentInBase64 = [Convert]::ToBase64String([IO.File]::ReadAllBytes($AttachmentPath))
    })
  }
  Invoke-RestMethod -Method Post `
    -Uri "$CommunicationEndpoint/emails:send?api-version=2023-03-31" `
    -Headers @{ Authorization = "Bearer $token" } `
    -ContentType 'application/json' `
    -Body ($msg | ConvertTo-Json -Depth 10) | Out-Null
}

function New-TableHtml {
  param([object[]]$Rows, [string[]]$Headers)
  if (-not $Rows -or $Rows.Count -eq 0) { return "<p class='small'>None.</p>" }
  $sb = New-Object System.Text.StringBuilder
  [void]$sb.Append("<table><thead><tr>")
  foreach ($h in $Headers) { [void]$sb.AppendFormat("<th>{0}</th>", (HtmlEncode $h)) }
  [void]$sb.Append("</tr></thead><tbody>")
  foreach ($r in $Rows) {
    [void]$sb.Append("<tr>")
    foreach ($h in $Headers) { [void]$sb.AppendFormat("<td>{0}</td>", (HtmlEncode $r.$h)) }
    [void]$sb.Append("</tr>")
  }
  [void]$sb.Append("</tbody></table>")
  $sb.ToString()
}

# ---- Connect ----
Connect-AzAccount -Identity | Out-Null

# ---- KQL ----
$query = @'
securityresources
| where type =~ "microsoft.security/assessments"
| where (properties.metadata.assessmentType in~ ("BuiltIn", "CustomerManaged", "BuiltInPolicy"))
| where properties.risk.level in ("Low", "Medium", "High", "Critical") and tobool(properties.risk.isContextualRisk) == true
| extend recommendationCategory = tostring(properties.metadata.recommendationCategory)
| extend riskLevelText = tostring(properties.risk.level)
| extend severity = tostring(properties.metadata.severity)
| extend isSeverityBasedRiskEnabled = false
| extend riskLevelText = iff(isSeverityBasedRiskEnabled and isempty(riskLevelText), severity, riskLevelText)
| extend isContextualRisk = iff(isnull(properties.risk.isContextualRisk), false, tobool(properties.risk.isContextualRisk))
| extend riskLevel = case(riskLevelText =~ "Critical", 4,
                          riskLevelText =~ "High", 3,
                          riskLevelText =~ "Medium", 2,
                          riskLevelText =~ "Low", 1,
                          0)
| extend riskLevel = iff(isContextualRisk or isSeverityBasedRiskEnabled, riskLevel, 0)
| extend assessmentTypeSkimmed = case(
    tostring(properties.metadata.assessmentType) == "BuiltIn", "BuiltIn",
    tostring(properties.metadata.assessmentType) == "BuiltInPolicy", "BuiltIn",
    tostring(properties.metadata.assessmentType) == "CustomPolicy", "Custom",
    tostring(properties.metadata.assessmentType) == "CustomerManaged", "Custom",
    tostring(properties.metadata.assessmentType) == "ManualCustomPolicy", "Custom",
    tostring(properties.metadata.assessmentType) == "ManualBuiltInPolicy", "BuiltIn",
    dynamic(null))
| extend assessmentId = tolower(id)
| extend assessmentKey = name
| extend source = trim(' ', tolower(coalesce(tostring(properties.resourceDetails.Source), tostring(properties.resourceDetails.source))))
| extend statusCode = tostring(properties.status.code)
| extend resourceId = tolower(trim(" ", tostring(case(
    source =~ "azure", coalesce(properties.resourceDetails.Id, properties.resourceDetails.id),
    (source =~ "aws" and isnotempty(tostring(properties.resourceDetails.ConnectorId))), coalesce(properties.resourceDetails.Id, properties.resourceDetails.id),
    (source =~ "gcp" and isnotempty(tostring(properties.resourceDetails.ConnectorId))), coalesce(properties.resourceDetails.Id, properties.resourceDetails.id),
    source =~ "aws", properties.resourceDetails.AzureResourceId,
    source =~ "gcp", properties.resourceDetails.AzureResourceId,
    split(id, "/providers/Microsoft.Security/assessments/")[0]))))
| extend resourceName = tostring(coalesce(properties.resourceDetails.ResourceName, properties.resourceDetails.resourceName, properties.additionalData.CloudNativeResourceName, properties.additionalData.ResourceName, properties.additionalData.resourceName, split(resourceId, '/')[-1]))
| extend resourceType = tolower(coalesce(properties.resourceDetails.ResourceType, properties.resourceDetails.resourceType))
| extend riskFactors = iff(isnull(properties.risk.riskFactors), dynamic([]), properties.risk.riskFactors)
| extend attackPaths = array_length(iff(isnull(properties.risk.attackPathsReferences), dynamic([]), properties.risk.attackPathsReferences))
| extend displayName = tostring(properties.displayName)
| extend statusCause = tostring(properties.status.cause)
| extend isExempt = iff(statusCause == "Exempt", tobool(1), tobool(0))
| extend statusChangeDate = tostring(todatetime(properties.status.statusChangeDate))
| extend isSubAssessment = isnotempty((todynamic(properties.additionalData))["subAssessmentsLink"])
| extend isPreview = iff(isnull(properties.metadata.preview), tobool(0), tobool(properties.metadata.preview))
| extend gaPublishDate = tostring(properties.metadata.publishDates.ga)
| extend gaPublishDateParsed = iff(isempty(gaPublishDate), datetime(null), todatetime(strcat(substring(gaPublishDate, 6, 4), "-", substring(gaPublishDate, 0, 2), "-", substring(gaPublishDate, 3, 2))))
| extend isNew = isPreview != true and isnotnull(gaPublishDateParsed) and gaPublishDateParsed >= ago(30d) and gaPublishDateParsed <= now()
| extend recommendationStatusTags = array_sort_asc(set_difference(pack_array(
    iff(isPreview, "preview", ""),
    iff(isnotempty(recommendationCategory) and recommendationCategory !~ "Unknown", "newVersion", ""),
    iff(isSubAssessment, "setForDeprecation", ""),
    iff(isNew, "new", "")), dynamic([""])))
| extend connector = tolower(iff(id has "providers/Microsoft.Security/securityConnectors", extract("(.*/providers/Microsoft.Security/security[Cc]onnectors/[^/]*)", 1, id), ""))
| extend awsAccount = iff((source =~ "aws" and isnotempty(tostring(properties.resourceDetails.ConnectorId))), connector, dynamic(null))
| extend gcpProject = iff((source =~ "gcp" and isnotempty(tostring(properties.resourceDetails.ConnectorId))), connector, dynamic(null))
| extend accountName = iff(isnotempty(awsAccount), awsAccount, iff(isnotempty(gcpProject), gcpProject, dynamic(null)))
| extend recommendationManagementSources = tostring(coalesce((todynamic(properties.additionalData)).RecommendationManagementSources, (todynamic(properties.additionalData)).recommendationManagementSources))
| extend maturityLevel = case(isnull(properties.metadata.preview), "GA", tobool(properties.metadata.preview), "Preview", "GA")
| extend statusPerInitiative = properties.statusPerInitiative
| extend initiatives = coalesce(extract_all(@"""policyInitiativeName"":""(.*?)""", tostring(statusPerInitiative)), dynamic([]))
| where set_has_element(initiatives, "CIS Azure Foundations v1.4.0")
| project assessmentId, maturityLevel, initiatives, subscriptionId, statusChangeDate, isExempt,
          riskLevel, riskLevelText, isContextualRisk, riskFactors, attackPaths, statusCode, displayName,
          resourceId, assessmentKey, resourceType, resourceName, severity, assessmentTypeSkimmed,
          isSubAssessment, isPreview, recommendationCategory, recommendationStatusTags, recommendationManagementSources
| join kind=leftouter (
    securityresources
    | where type == 'microsoft.security/assessments/governanceassignments'
    | extend assignedResourceId = tolower(tostring(properties.assignedResourceId))
    | extend dueDate = todatetime(properties.remediationDueDate)
    | extend owner = iff(isempty(tostring(properties.owner)), "unspecified", tostring(properties.owner))
    | extend governanceStatus = case(
        isnull(todatetime(properties.remediationDueDate)), "NoDueDate",
        todatetime(properties.remediationDueDate) >= bin(now(), 1d), "OnTime",
        "Overdue")
    | project assignedResourceId, dueDate, owner, governanceStatus
  ) on $left.assessmentId == $right.assignedResourceId
| extend completionStatusNumber = case(statusCode == "Healthy", 1,
                                       governanceStatus == "Overdue", 5,
                                       governanceStatus == "OnTime", 4,
                                       statusCode == "Unhealthy", 3,
                                       isExempt, 7,
                                       1)
| extend completionStatus = case(completionStatusNumber == 5, "Overdue",
                                 completionStatusNumber == 4, "OnTime",
                                 completionStatusNumber == 3, "Unassigned",
                                 completionStatusNumber == 7, "Exempted",
                                 "Completed")
| where completionStatus in~ ("OnTime","Overdue","Unassigned")
| project-away assignedResourceId
| extend riskFactorsLength = array_length(riskFactors)
| extend dd = strcat(9-riskLevel, iff(riskFactors has_cs "Critical Resource", 0, 1), 9-riskFactorsLength, displayName)
| sort by dd asc
'@

# ---- Run query via REST API (paged) ----
$armToken = Get-PlainToken -ResourceUrl 'https://management.azure.com'
$uri      = 'https://management.azure.com/providers/Microsoft.ResourceGraph/resources?api-version=2022-10-01'
$headers  = @{ Authorization = "Bearer $armToken" }

$raw = @(); $skip = $null
do {
  $options = @{ resultFormat = 'objectArray'; '$top' = 1000 }
  if ($skip) { $options['$skipToken'] = $skip }
  $body = @{ query = $query; options = $options } | ConvertTo-Json -Depth 5

  $resp = Invoke-RestMethod -Method Post -Uri $uri -Headers $headers `
            -ContentType 'application/json' -Body $body
  $raw += @($resp.data)
  $skip = $resp.'$skipToken'
} while ($skip)
Write-Output "Rows returned: $($raw.Count)"

# ---- Flatten array columns so the CSV is readable ----
$results = foreach ($row in $raw) {
  $o = [ordered]@{}
  foreach ($p in $row.PSObject.Properties) {
    $v = $p.Value
    if ($v -is [System.Collections.IEnumerable] -and $v -isnot [string]) { $v = ($v -join '; ') }
    $o[$p.Name] = $v
  }
  [pscustomobject]$o
}

# ---- CSV attachment ----
$csv = Join-Path $env:TEMP ("CIS_Azure_Foundations_v1.4.0_Report_{0}.csv" -f (Get-Date).ToUniversalTime().ToString('dd-MM-yyyy'))
$results | Export-Csv -Path $csv -NoTypeInformation -Encoding UTF8

# ---- Build email ----
$unassigned = @($results | Where-Object completionStatus -eq 'Unassigned')
$onTime     = @($results | Where-Object completionStatus -eq 'OnTime')
$overdue    = @($results | Where-Object completionStatus -eq 'Overdue')
$subject    = "CIS Azure Foundations v1.4.0 Report - Unassigned: {0}, OnTime: {1}, Overdue: {2} - by {3}" -f $unassigned.Count, $onTime.Count, $overdue.Count, $ScriptAuthor

$generatedUtc = (Get-Date).ToUniversalTime().ToString("yyyy-MM-ddTHH:mm:ssZ")
$bySeverity = $results | Group-Object riskLevelText | ForEach-Object {
  [pscustomobject]@{ RiskLevel = $_.Name; Count = $_.Count }
}
$statusRows = @(
  [pscustomobject]@{ Metric='Unassigned'; Count=$unassigned.Count },
  [pscustomobject]@{ Metric='OnTime';     Count=$onTime.Count },
  [pscustomobject]@{ Metric='Overdue';    Count=$overdue.Count },
  [pscustomobject]@{ Metric='Total';      Count=$results.Count }
)
$top = $results | Select-Object -First 25

$html = @()
$html += '<html><head><style>'
$html += 'body { font-family: Segoe UI, Arial, sans-serif; font-size: 13px; }'
$html += 'table { border-collapse: collapse; width: 100%; }'
$html += 'th, td { border: 1px solid #ddd; padding: 6px; }'
$html += 'th { background: #f4f4f4; text-align: left; }'
$html += '.small { color:#666; font-size:12px; }'
$html += '.section { margin-top:16px; }'
$html += '</style></head><body>'
$html += ("<h2>CIS Azure Foundations v1.4.0 - Weekly Report</h2><p>Dear Team, please find the full report attached.<br/>Generated (UTC): <strong>{0}</strong><br/><span class='small'>Script creator: <strong>{1}</strong></span></p>" -f $generatedUtc, (HtmlEncode $ScriptAuthor))
$html += "<div class='section'><h3>Summary by status</h3>" + (New-TableHtml -Rows $statusRows -Headers @('Metric','Count')) + "</div>"
$html += "<div class='section'><h3>Summary by risk level</h3>" + (New-TableHtml -Rows $bySeverity -Headers @('RiskLevel','Count')) + "</div>"
$html += "<div class='section'><h3>Top 25 (highest risk first)</h3>" + (New-TableHtml -Rows $top -Headers @('displayName','riskLevelText','completionStatus','resourceName','resourceType','subscriptionId')) + "</div>"
$html += '</body></html>'
$htmlBody = $html -join [Environment]::NewLine

# ---- Send ----
Send-AcsEmail -CommunicationEndpoint $CommunicationEndpoint `
              -FromAddress $FromAddress `
              -To $To `
              -Subject $subject `
              -HtmlBody $htmlBody `
              -AttachmentPath $csv

Write-Output ("CIS report email sent to: {0}" -f ($To -join ', '))
