securityresources
       | where type =~ "microsoft.security/assessments"
       | where (// AssessmentsQueryBuilder.predicates.isOneQueueSupportedAssessment
           (properties.metadata.assessmentType in~ ("BuiltIn", "CustomerManaged", "BuiltInPolicy")))
       | where properties.risk.level in ("Low", "Medium", "High", "Critical") and tobool(properties.risk.isContextualRisk) == true
       | extend recommendationCategory = (// AssessmentsQueryBuilder.columnDefinitions.recommendationCategory
               (tostring(properties.metadata.recommendationCategory)))
       | extend riskLevelText = (// AssessmentsQueryBuilder.columnDefinitions.riskLevelText
               (tostring(properties.risk.level)))
       | extend severity = (// AssessmentsQueryBuilder.columnDefinitions.severity
               (tostring(properties.metadata.severity)))
       | extend isSeverityBasedRiskEnabled = false
       | extend riskLevelText = iff(isSeverityBasedRiskEnabled and isempty(riskLevelText), severity, riskLevelText)
       | extend isContextualRisk = (// AssessmentsQueryBuilder.columnDefinitions.isContextualRisk
               (iff(isnull(properties.risk.isContextualRisk), false, tobool(properties.risk.isContextualRisk))))
       | extend riskLevel = (// AssessmentsQueryBuilder.columnDefinitions.riskLevel
               (case(riskLevelText =~ "Critical", 4,
                 riskLevelText =~ "High", 3,
                 riskLevelText =~ "Medium", 2,
                 riskLevelText =~ "Low", 1,
                 0)))
       | extend riskLevel = iff(isContextualRisk or isSeverityBasedRiskEnabled, riskLevel, 0)
       | extend assessmentTypeSkimmed = (// AssessmentsQueryBuilder.columnDefinitions.recommendationType
               (case(
                   tostring(properties.metadata.assessmentType) == "BuiltIn", "BuiltIn",
                   tostring(properties.metadata.assessmentType) == "BuiltInPolicy", "BuiltIn",
                   tostring(properties.metadata.assessmentType) == "CustomPolicy", "Custom",
                   tostring(properties.metadata.assessmentType) == "CustomerManaged", "Custom",
                   tostring(properties.metadata.assessmentType) == "ManualCustomPolicy", "Custom",
                   tostring(properties.metadata.assessmentType) == "ManualBuiltInPolicy", "BuiltIn",
                   dynamic(null)
               )))
       | extend assessmentId = tolower(id)
       | extend assessmentKey = (// AssessmentsQueryBuilder.columnDefinitions.assessmentKey
               (name))
       | where subscriptionId in~ ("141c766d-da02-4c3d-9585-c6f7c9d75254","262f49ca-b135-418b-99d9-b72784756c57","452075f1-9156-4e7b-b465-3f33939c1676","615cab3e-fb80-40f0-9781-bba5199cc183","7445369d-e7e5-4ba8-b4e0-a3da378def4c","95f62829-7fc6-4450-bacd-9d2fece7522d","f98df64d-e388-4ec0-a1a7-6a7a78f284b8","8921dd79-7499-4024-badf-33c09ea40d15","c00a0e40-646e-4509-84fe-9f317ec2e93f","c26a9fa0-7b2f-4ead-961a-48bffb6a60da","ca0752e6-7c8f-46f8-9aa5-160259aca716","decf6cfd-6404-41b2-b791-9df7b7ee7904","0c910b3c-690a-4e68-938d-a82ea051ebb6","482fd918-1be2-467a-bed9-f55fddd2827d","576b6430-0cf7-4e27-8d1d-177a54acf2df","5911f28f-127c-448e-88a1-a0c2b43ef280","858321fa-5c45-4818-8bd4-69c184174418","7ddb0390-187a-497c-9ffa-ad9cd4177310","b0566cc6-aa67-4abc-9c3f-6d52ce3d9e74","b1af9052-f6e4-4233-845d-49a3d635b136","b976476b-1e8b-46e4-83d9-29b1be0c1eea","b872dc1b-7388-47d6-a693-11adb0057297","1a5ad8c0-103f-4b13-a230-cb651f28ed8d","f1a282df-8fbb-4c4f-9f6b-5dd42fa9600d","6c83a691-dbe5-46cf-99a4-ff259af5a5d9","72ac4f8b-c190-4728-a89e-de59428327ea","e649236d-ee29-4cb4-94e7-99983fce2b10","c3e18a39-4d46-4001-936a-4ae54cdaef97","6d98d9d5-185b-4e9d-92a9-a2f0e7029b50","4923f30c-1022-4f77-bc53-016421be1c5e","411af068-d3da-47c2-81fd-a548fa4f3084","30fa4214-a493-4840-a04d-a9654f33ce33","a3364a8a-cfac-4466-b8ba-067bdb947a5a","013919b0-2ef0-470e-8edf-1b8dc341b21e","5bdb1978-288f-494e-8bb1-b32f51e2fad1","5ee5fc70-e289-4f67-b5af-4763e1fa5e96","6dc57d96-48bc-449c-bd58-60dd1ba8fb50","a780ea3e-8b31-4711-98da-c324a0709265","c31fc519-3f28-4b51-8087-42ae36dfe7b2","c9437f94-ab78-4e1b-90f3-96eeafcffff1","009b82f0-3cfe-49de-8cc2-574f59ae6aa1","59dad4ae-da3b-4c0c-9919-d7f2febd2de4","63ed9edb-e0b1-44fb-9b4f-dcfeb49b6960","d5dd2dab-0354-4248-acc9-6a6ccaf908ed","5f86a467-677c-426b-ba47-ba7aa329984b","3d6f381e-f19d-4c40-906f-d10616072e6a","709617e3-e1b0-4ac5-ace8-d41c6ac37c2e","644cb69a-4247-4292-810f-e7cef672def8","0d5e8148-b17e-41e8-a3d0-9fc540c78b3f","3b3a20e5-72a7-4761-8fb1-6a5415bef6c6","f8396a5e-f7d7-4482-8059-95807b69da5a","eb4aab20-323a-4966-914a-d679f51cef66","dda5f6cc-9f74-472c-bd51-83448774ccae","b72ff19e-3b75-4da6-9bd2-77d952dcf4cb","b4eca13e-a970-4256-997c-7890d34cc832","760ceb27-b227-4ef7-afcc-f9a95cb24344","33831a96-e69f-457a-8417-ec5ae29408ba","0243a963-87a0-45f5-9847-e688f3cdfa7d","897ec139-ffc0-4b2c-84ec-794a7a8fd1ed","86bf328e-ccc8-42e5-b8fd-d23b06aaeb55","cf18eaa9-20a7-49eb-a4be-9e3a7052170d","ef856ebe-dd15-4abe-8f41-be01f26b15be","3979174b-1346-44fc-839b-aef2ec74ef24","49a6a24f-ced3-47fd-ac77-b3f98bebfaf1","873e0b25-d58c-4520-8406-20c62d2ec347","0cd0681c-7107-477a-9331-e2ff7a68edf7","e701f5ae-d4f6-45a4-a4d9-e82070325ca3","608ea29c-aca9-4278-aa95-d8db59946e4c","656ad2d7-32c0-43f7-8afb-0d1ee9938883","a2f27d03-7ba2-4c38-81a3-762f33509589","9d2da7e7-b28b-4ae4-ab6b-a9f7572a8a78","e176fef7-4a2f-4d90-b719-77734010dc92","96ebbc6f-1816-4f0f-ad55-d062bd72ca11","f06aec4e-de0d-47c3-b12d-084502275a74","02712755-d351-429b-81fc-dec10362c996","0dc500c7-1840-48e4-b338-9fe5d61f065a","11eb800d-f9d6-4e0f-8a00-772dc5197852","154f4683-1d7e-4493-9b4a-18f38708af40","20e65c8b-933a-40ce-bb9f-5eea59e15f6c","233af8ba-6316-40ae-9557-a5cf852fb84e","24ca3da6-f1ef-4c58-a029-10815d48a076","2ea224eb-1cec-4dea-aa64-dd70511b51b1","3946918c-8337-4ea9-857f-f800b3b013d3","468310eb-aa67-4b07-8bdf-1585e8f6fa9f","4d00099d-457a-4588-8321-c014c5873060","54fe8ad8-813f-4be3-92f3-a31c365b851a","55241112-3e94-41de-af99-b987312aeef1","576f405c-2167-421b-bd9a-e62073f71fb3","658a364a-5e84-47ff-8335-ed387adb6cae","74849d99-86e6-479e-a902-eafddd8ec16c","7a00e0f6-f366-400e-84a7-e9dfac54f6e2","7f1bb2ff-64d5-4711-9286-7e3d3bb3e473","9d2e0448-2f93-400e-aeca-17ec71abe144","a201a781-2bec-4ce7-aad7-0e03f912f7af","ab503ade-b0fd-43a9-8b89-34dcc8937b14","bbcebc12-aba7-47db-8da2-b9ccbfd7bf66","be246c20-d481-4205-867c-f7783c6b0cf5","d42f760f-5b37-4f2a-a32d-d254469cdf3d","d4e24a91-6adb-4400-984f-78d87a9e277e","d726bd8c-ed5c-444f-adb3-f3dbfcf8970c","dcd42ea7-523b-485f-a028-394a6819c3b1","e503db2b-0a24-43d8-bf0d-473ce705aafc","e7110ca1-b750-4541-8e39-baca69468943","e7b801c6-efd8-4703-8c41-796c76038ec0","f12eb8ec-8354-493d-a842-57696dfc8a5c","fa4858ae-e9cb-4e3d-a162-a8eb27c6354f","07fe0819-972d-4d1f-9133-8ede63902a32","2e5ce5e4-edcd-49d0-a5e0-4d0e16391c7c","4ac47693-c209-4ff4-8cff-f477e0ac674e","50683a4a-a767-4afa-90a9-c353e81cec77","8b68d834-75ad-4669-af62-9679e19aac4f")
       | extend source = (// AssessmentsQueryBuilder.columnDefinitions.source
               (trim(' ', tolower(coalesce(tostring(properties.resourceDetails.Source), tostring(properties.resourceDetails.source))))))
       | extend statusCode = (// AssessmentsQueryBuilder.columnDefinitions.statusCode
               (tostring(properties.status.code)))
       | extend resourceId = (// AssessmentsQueryBuilder.columnDefinitions.resourceId
               (tolower(trim(" ", tostring(case(source =~ "azure", coalesce(properties.resourceDetails.Id, properties.resourceDetails.id),
           (// AssessmentsQueryBuilder.predicates.newAwsAssessmentIndicator
           (source =~ "aws" and isnotempty(tostring(properties.resourceDetails.ConnectorId)))), coalesce(properties.resourceDetails.Id, properties.resourceDetails.id),
           (// AssessmentsQueryBuilder.predicates.newGcpAssessmentIndicator
           (source =~ "gcp" and isnotempty(tostring(properties.resourceDetails.ConnectorId)))), coalesce(properties.resourceDetails.Id, properties.resourceDetails.id),
           source =~ "aws", properties.resourceDetails.AzureResourceId,
           source =~ "gcp", properties.resourceDetails.AzureResourceId,
           split(id, "/providers/Microsoft.Security/assessments/")[0]
           ))))))
       | extend resourceName = (// AssessmentsQueryBuilder.columnDefinitions.resourceName
               (tostring(coalesce(properties.resourceDetails.ResourceName, properties.resourceDetails.resourceName, properties.additionalData.CloudNativeResourceName, properties.additionalData.ResourceName, properties.additionalData.resourceName, split(resourceId, '/')[-1]))))
       | extend resourceType = (// AssessmentsQueryBuilder.columnDefinitions.typeFullPath
               (tolower(coalesce(properties.resourceDetails.ResourceType, properties.resourceDetails.resourceType))))
       | extend riskFactors = (// AssessmentsQueryBuilder.columnDefinitions.riskFactors
               (iff(isnull(properties.risk.riskFactors), dynamic([]), properties.risk.riskFactors))) // riskFactors is used for sorting also
       | extend attackPaths = array_length((// AssessmentsQueryBuilder.columnDefinitions.attackPaths
               (iff(isnull(properties.risk.attackPathsReferences), dynamic([]), properties.risk.attackPathsReferences))))
       | extend displayName = (// AssessmentsQueryBuilder.columnDefinitions.displayName
               (tostring(properties.displayName)))
       | extend statusCause = (// AssessmentsQueryBuilder.columnDefinitions.statusCause
               (tostring(properties.status.cause)))
       | extend isExempt = (// AssessmentsQueryBuilder.columnDefinitions.isExempt
               (iff(statusCause == "Exempt", tobool(1), tobool(0))))
       | extend statusChangeDate = tostring((// AssessmentsQueryBuilder.columnDefinitions.statusChangeDate
               (todatetime(properties.status.statusChangeDate))))
       | extend isSubAssessment = isnotempty((// AssessmentsQueryBuilder.columnDefinitions.additionalData
               (todynamic(properties.additionalData)))["subAssessmentsLink"])
       | extend isPreview = ((// AssessmentsQueryBuilder.columnDefinitions.preview
               (iff(isnull(properties.metadata.preview), tobool(0), tobool(properties.metadata.preview)))))
       | extend gaPublishDate = tostring(properties.metadata.publishDates.ga)
       | extend gaPublishDateParsed = iff(isempty(gaPublishDate), datetime(null), todatetime(strcat(substring(gaPublishDate, 6, 4), "-", substring(gaPublishDate, 0, 2), "-", substring(gaPublishDate, 3, 2))))
       | extend isNew = isPreview != true and isnotnull(gaPublishDateParsed) and gaPublishDateParsed >= ago(30d) and gaPublishDateParsed <= now()
       | extend recommendationStatusTags = array_sort_asc(set_difference(pack_array(
           iff(isPreview, "preview", ""),
           iff(isnotempty(recommendationCategory) and recommendationCategory !~ "Unknown", "newVersion", ""),
           iff(isSubAssessment, "setForDeprecation", ""),
           iff(isNew, "new", "")
       ), dynamic([""])))
       | extend connector = tolower((// AssessmentsQueryBuilder.columnDefinitions.securityConnector
               (iff(id has "providers/Microsoft.Security/securityConnectors", extract("(.*/providers/Microsoft.Security/security[Cc]onnectors/[^/]*)", 1, id), ""))))
       | extend awsAccount = (// AssessmentsQueryBuilder.columnDefinitions.awsAccount
               (iff((// AssessmentsQueryBuilder.predicates.newAwsAssessmentIndicator
           (source =~ "aws" and isnotempty(tostring(properties.resourceDetails.ConnectorId)))), connector, dynamic(null))))
       | extend gcpProject = (// AssessmentsQueryBuilder.columnDefinitions.gcpProject
               (iff((// AssessmentsQueryBuilder.predicates.newGcpAssessmentIndicator
           (source =~ "gcp" and isnotempty(tostring(properties.resourceDetails.ConnectorId)))), connector, dynamic(null))))
       | extend accountName = iff(isnotempty(awsAccount), awsAccount, iff(isnotempty(gcpProject), gcpProject, dynamic(null)))
       | extend recommendationManagementSources = tostring(coalesce((// AssessmentsQueryBuilder.columnDefinitions.additionalData
               (todynamic(properties.additionalData))).RecommendationManagementSources, (// AssessmentsQueryBuilder.columnDefinitions.additionalData
               (todynamic(properties.additionalData))).recommendationManagementSources))
       | extend maturityLevel = (// AssessmentsQueryBuilder.columnDefinitions.maturityLevel
               (case(
                   isnull(properties.metadata.preview), "GA",
                   tobool(properties.metadata.preview), "Preview",
                   "GA")))
       | extend statusPerInitiative = (// AssessmentsQueryBuilder.columnDefinitions.statusPerInitiative
               (properties.statusPerInitiative))
       | extend initiatives = coalesce(extract_all(@"""policyInitiativeName"":""(.*?)""", tostring(statusPerInitiative)), dynamic([]))
                       | where set_has_element(initiatives, "CIS Azure Foundations v1.4.0")
       | project assessmentId,
                   maturityLevel,
                   initiatives,
                    subscriptionId,
                   statusChangeDate,
                   isExempt,
                   riskLevel,
                   riskLevelText,
                   isContextualRisk,
                   riskFactors,
                   attackPaths,
                   statusCode,
                   displayName,
                   resourceId,               
                   assessmentKey,
                   resourceType,
                   resourceName,
                   severity,
                   assessmentTypeSkimmed,
                   isSubAssessment,
                   isPreview,
                   recommendationCategory,
                   recommendationStatusTags,
                   recommendationManagementSources
           | join kind=leftouter (
               securityresources
       | where type == 'microsoft.security/assessments/governanceassignments'
       | extend assignedResourceId = tolower((// GovernanceAssignmentsQueryBuilder.columnDefinitions.assignedResourceId
               iff(type == "microsoft.security/assessments/governanceassignments", tostring(properties.assignedResourceId), dynamic(null))))
       | extend dueDate = (// GovernanceAssignmentsQueryBuilder.columnDefinitions.remediationDueDate
               iff(type == "microsoft.security/assessments/governanceassignments", todatetime(properties.remediationDueDate), dynamic(null)))
       | extend owner = (// GovernanceAssignmentsQueryBuilder.columnDefinitions.owner
               iff(type == "microsoft.security/assessments/governanceassignments", iff(isempty(tostring(properties.owner)), "unspecified", tostring(properties.owner)), dynamic(null)))
       | extend governanceStatus = (// GovernanceAssignmentsQueryBuilder.columnDefinitions.completionStatus
               iff(type == "microsoft.security/assessments/governanceassignments", case(
                           isnull(todatetime(properties.remediationDueDate)), "NoDueDate",
                           todatetime(properties.remediationDueDate) >= bin(now(), 1d), "OnTime",
                           "Overdue"
                       ), dynamic(null)))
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
