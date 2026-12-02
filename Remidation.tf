2026-12-02T11:19:13.1544949Z Terraform used the selected providers to generate the following execution
2026-12-02T11:19:13.1545284Z plan. Resource actions are indicated with the following symbols:
2026-12-02T11:19:13.1545609Z   [32m+[0m create[0m
2026-12-02T11:19:13.1545886Z   [33m~[0m update in-place[0m
2026-12-02T11:19:13.1546186Z   [31m-[0m destroy[0m
2026-12-02T11:19:13.1546509Z  [36m<=[0m read (data resources)[0m
2026-12-02T11:19:13.1546636Z 
2026-12-02T11:19:13.1546886Z Terraform will perform the following actions:
2026-12-02T11:19:13.1547029Z 
2026-12-02T11:19:13.1547352Z [1m  # data.azurerm_kubernetes_cluster.aks[0m will be read during apply
2026-12-02T11:19:13.1547683Z   # (depends on a resource or a module with changes pending)
2026-12-02T11:19:13.1548029Z [0m [36m<=[0m[0m data "azurerm_kubernetes_cluster" "aks" {
2026-12-02T11:19:13.1548410Z       [32m+[0m[0m aci_connector_linux                              = (known after apply)
2026-12-02T11:19:13.1548781Z       [32m+[0m[0m agent_pool_profile                               = (known after apply)
2026-12-02T11:19:13.1549171Z       [32m+[0m[0m api_server_authorized_ip_ranges                  = (known after apply)
2026-12-02T11:19:13.1549564Z       [32m+[0m[0m azure_active_directory_role_based_access_control = (known after apply)
2026-12-02T11:19:13.1549958Z       [32m+[0m[0m azure_policy_enabled                             = (known after apply)
2026-12-02T11:19:13.1550327Z       [32m+[0m[0m bootstrap_profile                                = (known after apply)
2026-12-02T11:19:13.1550785Z       [32m+[0m[0m current_kubernetes_version                       = (known after apply)
2026-12-02T11:19:13.1551170Z       [32m+[0m[0m disk_encryption_set_id                           = (known after apply)
2026-12-02T11:19:13.1551522Z       [32m+[0m[0m dns_prefix                                       = (known after apply)
2026-12-02T11:19:13.1551876Z       [32m+[0m[0m fqdn                                             = (known after apply)
2026-12-02T11:19:13.1552232Z       [32m+[0m[0m http_application_routing_enabled                 = (known after apply)
2026-12-02T11:19:13.1552627Z       [32m+[0m[0m http_application_routing_zone_name               = (known after apply)
2026-12-02T11:19:13.1552981Z       [32m+[0m[0m id                                               = (known after apply)
2026-12-02T11:19:13.1553327Z       [32m+[0m[0m identity                                         = (known after apply)
2026-12-02T11:19:13.1553700Z       [32m+[0m[0m ingress_application_gateway                      = (known after apply)
2026-12-02T11:19:13.1554063Z       [32m+[0m[0m key_management_service                           = (known after apply)
2026-12-02T11:19:13.1554446Z       [32m+[0m[0m key_vault_secrets_provider                       = (known after apply)
2026-12-02T11:19:13.1554882Z       [32m+[0m[0m kube_admin_config                                = (sensitive value)
2026-12-02T11:19:13.1555344Z       [32m+[0m[0m kube_admin_config_raw                            = (sensitive value)
2026-12-02T11:19:13.1555691Z       [32m+[0m[0m kube_config                                      = (sensitive value)
2026-12-02T11:19:13.1556053Z       [32m+[0m[0m kube_config_raw                                  = (sensitive value)
2026-12-02T11:19:13.1556402Z       [32m+[0m[0m kubelet_identity                                 = (known after apply)
2026-12-02T11:19:13.1556773Z       [32m+[0m[0m kubernetes_version                               = (known after apply)
2026-12-02T11:19:13.1557128Z       [32m+[0m[0m linux_profile                                    = (known after apply)
2026-12-02T11:19:13.1557486Z       [32m+[0m[0m location                                         = (known after apply)
2026-12-02T11:19:13.1557845Z       [32m+[0m[0m microsoft_defender                               = (known after apply)
2026-12-02T11:19:13.1558209Z       [32m+[0m[0m name                                             = "aks-nl-myte1-acc-euw-aks-001"
2026-12-02T11:19:13.1558583Z       [32m+[0m[0m network_profile                                  = (known after apply)
2026-12-02T11:19:13.1558937Z       [32m+[0m[0m node_resource_group                              = (known after apply)
2026-12-02T11:19:13.1559311Z       [32m+[0m[0m node_resource_group_id                           = (known after apply)
2026-12-02T11:19:13.1559666Z       [32m+[0m[0m oidc_issuer_enabled                              = (known after apply)
2026-12-02T11:19:13.1560041Z       [32m+[0m[0m oidc_issuer_url                                  = (known after apply)
2026-12-02T11:19:13.1560384Z       [32m+[0m[0m oms_agent                                        = (known after apply)
2026-12-02T11:19:13.1560754Z       [32m+[0m[0m open_service_mesh_enabled                        = (known after apply)
2026-12-02T11:19:13.1561136Z       [32m+[0m[0m private_cluster_enabled                          = (known after apply)
2026-12-02T11:19:13.1561496Z       [32m+[0m[0m private_fqdn                                     = (known after apply)
2026-12-02T11:19:13.1561879Z       [32m+[0m[0m resource_group_name                              = "rg-nl-myte1-acc-euw-aks-001"
2026-12-02T11:19:13.1562263Z       [32m+[0m[0m role_based_access_control_enabled                = (known after apply)
2026-12-02T11:19:13.1562647Z       [32m+[0m[0m service_mesh_profile                             = (known after apply)
2026-12-02T11:19:13.1563001Z       [32m+[0m[0m service_principal                                = (known after apply)
2026-12-02T11:19:13.1563440Z       [32m+[0m[0m storage_profile                                  = (known after apply)
2026-12-02T11:19:13.1563782Z       [32m+[0m[0m tags                                             = (known after apply)
2026-12-02T11:19:13.1564137Z       [32m+[0m[0m windows_profile                                  = (known after apply)
2026-12-02T11:19:13.1564397Z     }
2026-12-02T11:19:13.1564477Z 
2026-12-02T11:19:13.1564912Z [1m  # azurerm_key_vault_certificate.argocd_ssl_certificate[0][0m will be updated in-place
2026-12-02T11:19:13.1565322Z [0m  [33m~[0m[0m resource "azurerm_key_vault_certificate" "argocd_ssl_certificate" {
2026-12-02T11:19:13.1565743Z         id                              = "https://kvnlmyte1accuwaks001.vault.azure.net/certificates/argocd-mytennet-acc-tennet-cloud/548559974819485d89fb5d8171c44a1e"
2026-12-02T11:19:13.1566120Z         name                            = "argocd-mytennet-acc-tennet-cloud"
2026-12-02T11:19:13.1566446Z       [33m~[0m[0m tags                            = {
2026-12-02T11:19:13.1566803Z           [31m-[0m[0m "CertificateOwner" = "tennetrun.in@capgemini.com" [90m-> null[0m[0m
2026-12-02T11:19:13.1567093Z         }
2026-12-02T11:19:13.1567382Z         [90m# (11 unchanged attributes hidden)[0m[0m
2026-12-02T11:19:13.1567515Z 
2026-12-02T11:19:13.1567795Z         [90m# (2 unchanged blocks hidden)[0m[0m
2026-12-02T11:19:13.1568124Z     }
2026-12-02T11:19:13.1568202Z 
2026-12-02T11:19:13.1568536Z [1m  # azurerm_resource_group.aks_resources[0m will be updated in-place
2026-12-02T11:19:13.1568905Z [0m  [33m~[0m[0m resource "azurerm_resource_group" "aks_resources" {
2026-12-02T11:19:13.1569323Z         id         = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-003"
2026-12-02T11:19:13.1569645Z         name       = "rg-nl-myte1-acc-euw-aks-003"
2026-12-02T11:19:13.1569939Z       [33m~[0m[0m tags       = {
2026-12-02T11:19:13.1570212Z             "ApplicationName"      = "MyTenneT"
2026-12-02T11:19:13.1570489Z             "ApproverContact"      = "coos.walinga@tennet.eu"
2026-12-02T11:19:13.1570790Z             "BusinessContact"      = "carry.block@tennet.eu"
2026-12-02T11:19:13.1571157Z           [33m~[0m[0m "BusinessLevel"        = "non-critical" [33m->[0m[0m "Non-critical"
2026-12-02T11:19:13.1571467Z             "BusinessUnit"         = "BTO-SM-CA"
2026-12-02T11:19:13.1571720Z             "CMDB-ID"              = "BA00098"
2026-12-02T11:19:13.1571990Z             "CostCentre"           = "I-1000110-13-07-01"
2026-12-02T11:19:13.1572248Z             "CreatedBy"            = "terraform"
2026-12-02T11:19:13.1572518Z             "DataClassification"   = "C3 I3 A3"
2026-12-02T11:19:13.1572773Z             "DateCreated"          = "01-08-2025"
2026-12-02T11:19:13.1573036Z             "DisasterRecovery"     = "false"
2026-12-02T11:19:13.1573288Z             "Environment"          = "Acceptance"
2026-12-02T11:19:13.1573567Z             "IaaSUpdateSchedule"   = "1month3wednesday"
2026-12-02T11:19:13.1573839Z             "OperationsCommitment" = "MCP_RUN"
2026-12-02T11:19:13.1574139Z             "OperationsContact"    = "team.thechallengers@tennet.eu"
2026-12-02T11:19:13.1574411Z             "OrgCode"              = "Ten"
2026-12-02T11:19:13.1574755Z             "Owner"                = "emma.van.der.veen@tennet.eu"
2026-12-02T11:19:13.1575122Z           [31m-[0m[0m "OwnerEmail"           = "emma.van.der.veen@tennet.eu" [90m-> null[0m[0m
2026-12-02T11:19:13.1575439Z             "RegionName"           = "Netherlands"
2026-12-02T11:19:13.1575706Z             "ServiceClass"         = "Bronze"
2026-12-02T11:19:13.1576050Z             "ServiceType"          = "CPS.MSA.24004.001"
2026-12-02T11:19:13.1576328Z             "SolutionGroup"        = "CAP MCP"
2026-12-02T11:19:13.1576588Z             "UnitCode"             = "CPS.MSA.24004.001"
2026-12-02T11:19:13.1576864Z             "Workload"             = "MyTenneT-acc1"
2026-12-02T11:19:13.1577114Z             "module"               = "landingzone"
2026-12-02T11:19:13.1577473Z         }
2026-12-02T11:19:13.1577758Z         [90m# (2 unchanged attributes hidden)[0m[0m
2026-12-02T11:19:13.1578014Z     }
2026-12-02T11:19:13.1578093Z 
2026-12-02T11:19:13.1578433Z [1m  # azurerm_role_assignment.aks_rbac_cluster_admin[0m will be created
2026-12-02T11:19:13.1578829Z [0m  [32m+[0m[0m resource "azurerm_role_assignment" "aks_rbac_cluster_admin" {
2026-12-02T11:19:13.1579215Z       [32m+[0m[0m condition_version                = (known after apply)
2026-12-02T11:19:13.1579552Z       [32m+[0m[0m id                               = (known after apply)
2026-12-02T11:19:13.1579890Z       [32m+[0m[0m name                             = (known after apply)
2026-12-02T11:19:13.1580260Z       [32m+[0m[0m principal_id                     = "395e0e50-f01f-4356-b798-5b5c91d5784a"
2026-12-02T11:19:13.1580634Z       [32m+[0m[0m principal_type                   = (known after apply)
2026-12-02T11:19:13.1580984Z       [32m+[0m[0m role_definition_id               = (known after apply)
2026-12-02T11:19:13.1581389Z       [32m+[0m[0m role_definition_name             = "Azure Kubernetes Service RBAC Cluster Admin"
2026-12-02T11:19:13.1581758Z       [32m+[0m[0m scope                            = (known after apply)
2026-12-02T11:19:13.1582123Z       [32m+[0m[0m skip_service_principal_aad_check = (known after apply)
2026-12-02T11:19:13.1582477Z     }
2026-12-02T11:19:13.1582558Z 
2026-12-02T11:19:13.1582920Z [1m  # azurerm_user_assigned_identity.ado_managed_identity[0m will be updated in-place
2026-12-02T11:19:13.1583328Z [0m  [33m~[0m[0m resource "azurerm_user_assigned_identity" "ado_managed_identity" {
2026-12-02T11:19:13.1583829Z         id                  = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-003/providers/Microsoft.ManagedIdentity/userAssignedIdentities/ado-nl-myte1-acc-euw-aks-identity"
2026-12-02T11:19:13.1584242Z         name                = "ado-nl-myte1-acc-euw-aks-identity"
2026-12-02T11:19:13.1584621Z       [33m~[0m[0m tags                = {
2026-12-02T11:19:13.1584991Z           [31m-[0m[0m "ApproverContact"   = "coos.walinga@tennet.eu" [90m-> null[0m[0m
2026-12-02T11:19:13.1585381Z           [31m-[0m[0m "BusinessContact"   = "carry.block@tennet.eu" [90m-> null[0m[0m
2026-12-02T11:19:13.1585798Z           [31m-[0m[0m "OperationsContact" = "team.thechallengers@tennet.eu" [90m-> null[0m[0m
2026-12-02T11:19:13.1586197Z           [31m-[0m[0m "Owner"             = "emma.van.der.veen@tennet.eu" [90m-> null[0m[0m
2026-12-02T11:19:13.1586596Z           [31m-[0m[0m "OwnerEmail"        = "emma.van.der.veen@tennet.eu" [90m-> null[0m[0m
2026-12-02T11:19:13.1586961Z           [31m-[0m[0m "RegionName"        = "Netherlands" [90m-> null[0m[0m
2026-12-02T11:19:13.1587227Z         }
2026-12-02T11:19:13.1587509Z         [90m# (6 unchanged attributes hidden)[0m[0m
2026-12-02T11:19:13.1587765Z     }
2026-12-02T11:19:13.1587846Z 
2026-12-02T11:19:13.1588221Z [1m  # module.aks.data.azurerm_user_assigned_identity.aks_ingress_uaid[0m will be read during apply
2026-12-02T11:19:13.1588566Z   # (depends on a resource or a module with changes pending)
2026-12-02T11:19:13.1588951Z [0m [36m<=[0m[0m data "azurerm_user_assigned_identity" "aks_ingress_uaid" {
2026-12-02T11:19:13.1589317Z       [32m+[0m[0m client_id           = (known after apply)
2026-12-02T11:19:13.1589640Z       [32m+[0m[0m id                  = (known after apply)
2026-12-02T11:19:13.1589979Z       [32m+[0m[0m isolation_scope     = (known after apply)
2026-12-02T11:19:13.1590303Z       [32m+[0m[0m location            = (known after apply)
2026-12-02T11:19:13.1590690Z       [32m+[0m[0m name                = "ingressapplicationgateway-aks-nl-myte1-acc-euw-aks-001"
2026-12-02T11:19:13.1591045Z       [32m+[0m[0m principal_id        = (known after apply)
2026-12-02T11:19:13.1591416Z       [32m+[0m[0m resource_group_name = "rg-nl-myte1-acc-euw-aks-nodes-001"
2026-12-02T11:19:13.1591843Z       [32m+[0m[0m tags                = (known after apply)
2026-12-02T11:19:13.1592175Z       [32m+[0m[0m tenant_id           = (known after apply)
2026-12-02T11:19:13.1592411Z     }
2026-12-02T11:19:13.1592505Z 
2026-12-02T11:19:13.1592833Z [1m  # module.aks.azurerm_application_gateway.appgw[0m will be updated in-place
2026-12-02T11:19:13.1593228Z [0m  [33m~[0m[0m resource "azurerm_application_gateway" "appgw" {
2026-12-02T11:19:13.1593717Z         id                                = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001"
2026-12-02T11:19:13.1594102Z         name                              = "appgw-nl-myte1-acc-euw-aks-001"
2026-12-02T11:19:13.1594371Z         tags                              = {
2026-12-02T11:19:13.1594695Z             "ApplicationName"        = "MyTenneT"
2026-12-02T11:19:13.1594983Z             "ApproverContact"        = "coos.walinga@tennet.eu"
2026-12-02T11:19:13.1595269Z             "BusinessContact"        = "carry.block@tennet.eu"
2026-12-02T11:19:13.1595558Z             "BusinessLevel"          = "non-critical"
2026-12-02T11:19:13.1595825Z             "BusinessUnit"           = "BTO-SM-CA"
2026-12-02T11:19:13.1596097Z             "CMDB-ID"                = "MyTenneT Cloud"
2026-12-02T11:19:13.1596361Z             "CostCentre"             = "I-1000110-13-07-01"
2026-12-02T11:19:13.1596712Z             "CreatedBy"              = "terraform"
2026-12-02T11:19:13.1596967Z             "DataClassification"     = "C3 I3 A3"
2026-12-02T11:19:13.1597238Z             "DateCreated"            = "01-08-2025"
2026-12-02T11:19:13.1597494Z             "DisasterRecovery"       = "false"
2026-12-02T11:19:13.1597767Z             "Environment"            = "Acceptance"
2026-12-02T11:19:13.1598049Z             "IaaSUpdateSchedule"     = "1month3wednesday"
2026-12-02T11:19:13.1598338Z             "OperationsCommitment"   = "MCP_RUN"
2026-12-02T11:19:13.1598636Z             "OperationsContact"      = "team.thechallengers@tennet.eu"
2026-12-02T11:19:13.1598915Z             "OrgCode"                = "ten"
2026-12-02T11:19:13.1599185Z             "Owner"                  = "emma.van.der.veen@tennet.eu"
2026-12-02T11:19:13.1599470Z             "OwnerEmail"             = "emma.van.der.veen@tennet.eu"
2026-12-02T11:19:13.1599754Z             "RegionName"             = "Netherlands"
2026-12-02T11:19:13.1600009Z             "ServiceClass"           = "Bronze"
2026-12-02T11:19:13.1600280Z             "ServiceType"            = "CPS.MSA.24004.001"
2026-12-02T11:19:13.1600540Z             "SolutionGroup"          = "CAP MCP"
2026-12-02T11:19:13.1600807Z             "UnitCode"               = "CPS.MSA.24003.001"
2026-12-02T11:19:13.1601065Z             "Workload"               = "MyTenneT-acc1"
2026-12-02T11:19:13.1601426Z             "managed-by-k8s-ingress" = "1.8.1/05a0d9c7/2025-04-04-14:12T-0700"
2026-12-02T11:19:13.1601736Z             "module"                 = "azure-kubernetes-service"
2026-12-02T11:19:13.1601994Z         }
2026-12-02T11:19:13.1602289Z         [90m# (9 unchanged attributes hidden)[0m[0m
2026-12-02T11:19:13.1602422Z 
2026-12-02T11:19:13.1602689Z       [31m-[0m[0m rewrite_rule_set {
2026-12-02T11:19:13.1603363Z           [31m-[0m[0m id   = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/rewriteRuleSets/crd-mytennet-acc-security-headers" [90m-> null[0m[0m
2026-12-02T11:19:13.1603921Z           [31m-[0m[0m name = "crd-mytennet-acc-security-headers" [90m-> null[0m[0m
2026-12-02T11:19:13.1604062Z 
2026-12-02T11:19:13.1604340Z           [31m-[0m[0m rewrite_rule {
2026-12-02T11:19:13.1604759Z               [31m-[0m[0m name          = "add-security-headers" [90m-> null[0m[0m
2026-12-02T11:19:13.1605120Z               [31m-[0m[0m rule_sequence = 100 [90m-> null[0m[0m
2026-12-02T11:19:13.1605253Z 
2026-12-02T11:19:13.1605542Z               [31m-[0m[0m response_header_configuration {
2026-12-02T11:19:13.1606013Z                   [31m-[0m[0m header_name  = "Strict-Transport-Security" [90m-> null[0m[0m
2026-12-02T11:19:13.1606449Z                   [31m-[0m[0m header_value = "max-age=31536000; includeSubDomains; preload; always" [90m-> null[0m[0m
2026-12-02T11:19:13.1606767Z                 }
2026-12-02T11:19:13.1607056Z               [31m-[0m[0m response_header_configuration {
2026-12-02T11:19:13.1607436Z                   [31m-[0m[0m header_name  = "X-Content-Type-Options" [90m-> null[0m[0m
2026-12-02T11:19:13.1607796Z                   [31m-[0m[0m header_value = "nosniff" [90m-> null[0m[0m
2026-12-02T11:19:13.1608065Z                 }
2026-12-02T11:19:13.1608270Z             }
2026-12-02T11:19:13.1608487Z         }
2026-12-02T11:19:13.1608563Z 
2026-12-02T11:19:13.1608839Z       [31m-[0m[0m ssl_certificate {
2026-12-02T11:19:13.1609121Z           # At least one attribute in this block is (or was) sensitive,
2026-12-02T11:19:13.1609428Z           # so its contents will not be displayed.
2026-12-02T11:19:13.1609664Z         }
2026-12-02T11:19:13.1609939Z       [31m-[0m[0m ssl_certificate {
2026-12-02T11:19:13.1610218Z           # At least one attribute in this block is (or was) sensitive,
2026-12-02T11:19:13.1610526Z           # so its contents will not be displayed.
2026-12-02T11:19:13.1610761Z         }
2026-12-02T11:19:13.1611035Z       [31m-[0m[0m ssl_certificate {
2026-12-02T11:19:13.1611380Z           # At least one attribute in this block is (or was) sensitive,
2026-12-02T11:19:13.1611683Z           # so its contents will not be displayed.
2026-12-02T11:19:13.1611918Z         }
2026-12-02T11:19:13.1612197Z       [32m+[0m[0m ssl_certificate {
2026-12-02T11:19:13.1612475Z           # At least one attribute in this block is (or was) sensitive,
2026-12-02T11:19:13.1612777Z           # so its contents will not be displayed.
2026-12-02T11:19:13.1613010Z         }
2026-12-02T11:19:13.1613286Z       [32m+[0m[0m ssl_certificate {
2026-12-02T11:19:13.1613567Z           # At least one attribute in this block is (or was) sensitive,
2026-12-02T11:19:13.1613869Z           # so its contents will not be displayed.
2026-12-02T11:19:13.1614104Z         }
2026-12-02T11:19:13.1614197Z 
2026-12-02T11:19:13.1614453Z       [31m-[0m[0m url_path_map {
2026-12-02T11:19:13.1615291Z           [31m-[0m[0m default_backend_address_pool_id     = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/backendAddressPools/pool-mytennet-acc-mytennet-frontend-service-80-bp-80" [90m-> null[0m[0m
2026-12-02T11:19:13.1615970Z           [31m-[0m[0m default_backend_address_pool_name   = "pool-mytennet-acc-mytennet-frontend-service-80-bp-80" [90m-> null[0m[0m
2026-12-02T11:19:13.1616830Z           [31m-[0m[0m default_backend_http_settings_id    = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/backendHttpSettingsCollection/bp-mytennet-acc-mytennet-frontend-service-80-80-mytennet-frontend-ingress" [90m-> null[0m[0m
2026-12-02T11:19:13.1617573Z           [31m-[0m[0m default_backend_http_settings_name  = "bp-mytennet-acc-mytennet-frontend-service-80-80-mytennet-frontend-ingress" [90m-> null[0m[0m
2026-12-02T11:19:13.1618368Z           [31m-[0m[0m default_rewrite_rule_set_id         = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/rewriteRuleSets/crd-mytennet-acc-security-headers" [90m-> null[0m[0m
2026-12-02T11:19:13.1618965Z           [31m-[0m[0m default_rewrite_rule_set_name       = "crd-mytennet-acc-security-headers" [90m-> null[0m[0m
2026-12-02T11:19:13.1619700Z           [31m-[0m[0m id                                  = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/urlPathMaps/url-e830d9bd0010386a07d89a4c7361b5bc" [90m-> null[0m[0m
2026-12-02T11:19:13.1620351Z           [31m-[0m[0m name                                = "url-e830d9bd0010386a07d89a4c7361b5bc" [90m-> null[0m[0m
2026-12-02T11:19:13.1620720Z             [90m# (2 unchanged attributes hidden)[0m[0m
2026-12-02T11:19:13.1620836Z 
2026-12-02T11:19:13.1621108Z           [31m-[0m[0m path_rule {
2026-12-02T11:19:13.1621821Z               [31m-[0m[0m backend_address_pool_id     = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/backendAddressPools/pool-mytennet-acc-mytennet-audit-service-8080-bp-8080" [90m-> null[0m[0m
2026-12-02T11:19:13.1622479Z               [31m-[0m[0m backend_address_pool_name   = "pool-mytennet-acc-mytennet-audit-service-8080-bp-8080" [90m-> null[0m[0m
2026-12-02T11:19:13.1623334Z               [31m-[0m[0m backend_http_settings_id    = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/backendHttpSettingsCollection/bp-mytennet-acc-mytennet-audit-service-8080-8080-mytennet-audit-ingress" [90m-> null[0m[0m
2026-12-02T11:19:13.1624052Z               [31m-[0m[0m backend_http_settings_name  = "bp-mytennet-acc-mytennet-audit-service-8080-8080-mytennet-audit-ingress" [90m-> null[0m[0m
2026-12-02T11:19:13.1625103Z               [31m-[0m[0m id                          = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/urlPathMaps/url-e830d9bd0010386a07d89a4c7361b5bc/pathRules/pr-mytennet-acc-mytennet-audit-ingress-rule-0-path-0" [90m-> null[0m[0m
2026-12-02T11:19:13.1625764Z               [31m-[0m[0m name                        = "pr-mytennet-acc-mytennet-audit-ingress-rule-0-path-0" [90m-> null[0m[0m
2026-12-02T11:19:13.1626115Z               [31m-[0m[0m paths                       = [
2026-12-02T11:19:13.1626419Z                   [31m-[0m[0m "/api/audit*",
2026-12-02T11:19:13.1626701Z                 ] [90m-> null[0m[0m
2026-12-02T11:19:13.1627027Z                 [90m# (5 unchanged attributes hidden)[0m[0m
2026-12-02T11:19:13.1627294Z             }
2026-12-02T11:19:13.1627573Z           [31m-[0m[0m path_rule {
2026-12-02T11:19:13.1628300Z               [31m-[0m[0m backend_address_pool_id     = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/backendAddressPools/pool-mytennet-acc-mytennet-auth-service-8080-bp-8080" [90m-> null[0m[0m
2026-12-02T11:19:13.1628937Z               [31m-[0m[0m backend_address_pool_name   = "pool-mytennet-acc-mytennet-auth-service-8080-bp-8080" [90m-> null[0m[0m
2026-12-02T11:19:13.1629771Z               [31m-[0m[0m backend_http_settings_id    = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/backendHttpSettingsCollection/bp-mytennet-acc-mytennet-auth-service-8080-8080-mytennet-auth-ingress" [90m-> null[0m[0m
2026-12-02T11:19:13.1630470Z               [31m-[0m[0m backend_http_settings_name  = "bp-mytennet-acc-mytennet-auth-service-8080-8080-mytennet-auth-ingress" [90m-> null[0m[0m
2026-12-02T11:19:13.1631317Z               [31m-[0m[0m id                          = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/urlPathMaps/url-e830d9bd0010386a07d89a4c7361b5bc/pathRules/pr-mytennet-acc-mytennet-auth-ingress-rule-0-path-0" [90m-> null[0m[0m
2026-12-02T11:19:13.1631960Z               [31m-[0m[0m name                        = "pr-mytennet-acc-mytennet-auth-ingress-rule-0-path-0" [90m-> null[0m[0m
2026-12-02T11:19:13.1632313Z               [31m-[0m[0m paths                       = [
2026-12-02T11:19:13.1632610Z                   [31m-[0m[0m "/api/auth*",
2026-12-02T11:19:13.1632969Z                 ] [90m-> null[0m[0m
2026-12-02T11:19:13.1633287Z                 [90m# (5 unchanged attributes hidden)[0m[0m
2026-12-02T11:19:13.1633529Z             }
2026-12-02T11:19:13.1633801Z           [31m-[0m[0m path_rule {
2026-12-02T11:19:13.1634589Z               [31m-[0m[0m backend_address_pool_id     = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/backendAddressPools/pool-mytennet-acc-mytennet-connections-service-8080-bp-8080" [90m-> null[0m[0m
2026-12-02T11:19:13.1635252Z               [31m-[0m[0m backend_address_pool_name   = "pool-mytennet-acc-mytennet-connections-service-8080-bp-8080" [90m-> null[0m[0m
2026-12-02T11:19:13.1636114Z               [31m-[0m[0m backend_http_settings_id    = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/backendHttpSettingsCollection/bp-mytennet-acc-mytennet-connections-service-80-13e6304029848ad124f0ebb34de7deb5" [90m-> null[0m[0m
2026-12-02T11:19:13.1637065Z               [31m-[0m[0m backend_http_settings_name  = "bp-mytennet-acc-mytennet-connections-service-80-13e6304029848ad124f0ebb34de7deb5" [90m-> null[0m[0m
2026-12-02T11:19:13.1637944Z               [31m-[0m[0m id                          = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/urlPathMaps/url-e830d9bd0010386a07d89a4c7361b5bc/pathRules/pr-mytennet-acc-mytennet-connections-ingress-rule-0-path-0" [90m-> null[0m[0m
2026-12-02T11:19:13.1638686Z               [31m-[0m[0m name                        = "pr-mytennet-acc-mytennet-connections-ingress-rule-0-path-0" [90m-> null[0m[0m
2026-12-02T11:19:13.1639063Z               [31m-[0m[0m paths                       = [
2026-12-02T11:19:13.1639356Z                   [31m-[0m[0m "/api/connections*",
2026-12-02T11:19:13.1639659Z                 ] [90m-> null[0m[0m
2026-12-02T11:19:13.1640015Z                 [90m# (5 unchanged attributes hidden)[0m[0m
2026-12-02T11:19:13.1640271Z             }
2026-12-02T11:19:13.1640531Z           [31m-[0m[0m path_rule {
2026-12-02T11:19:13.1641250Z               [31m-[0m[0m backend_address_pool_id     = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/backendAddressPools/pool-mytennet-acc-mytennet-content-service-8080-bp-8080" [90m-> null[0m[0m
2026-12-02T11:19:13.1641915Z               [31m-[0m[0m backend_address_pool_name   = "pool-mytennet-acc-mytennet-content-service-8080-bp-8080" [90m-> null[0m[0m
2026-12-02T11:19:13.1642765Z               [31m-[0m[0m backend_http_settings_id    = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/backendHttpSettingsCollection/bp-mytennet-acc-mytennet-content-service-8080-8080-mytennet-content-ingress" [90m-> null[0m[0m
2026-12-02T11:19:13.1643474Z               [31m-[0m[0m backend_http_settings_name  = "bp-mytennet-acc-mytennet-content-service-8080-8080-mytennet-content-ingress" [90m-> null[0m[0m
2026-12-02T11:19:13.1644339Z               [31m-[0m[0m id                          = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/urlPathMaps/url-e830d9bd0010386a07d89a4c7361b5bc/pathRules/pr-mytennet-acc-mytennet-content-ingress-rule-0-path-0" [90m-> null[0m[0m
2026-12-02T11:19:13.1645069Z               [31m-[0m[0m name                        = "pr-mytennet-acc-mytennet-content-ingress-rule-0-path-0" [90m-> null[0m[0m
2026-12-02T11:19:13.1645441Z               [31m-[0m[0m paths                       = [
2026-12-02T11:19:13.1645727Z                   [31m-[0m[0m "/api/content*",
2026-12-02T11:19:13.1646108Z                 ] [90m-> null[0m[0m
2026-12-02T11:19:13.1646410Z                 [90m# (5 unchanged attributes hidden)[0m[0m
2026-12-02T11:19:13.1646667Z             }
2026-12-02T11:19:13.1646926Z           [31m-[0m[0m path_rule {
2026-12-02T11:19:13.1647669Z               [31m-[0m[0m backend_address_pool_id     = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/backendAddressPools/pool-mytennet-acc-mytennet-individuals-service-8080-bp-8080" [90m-> null[0m[0m
2026-12-02T11:19:13.1648341Z               [31m-[0m[0m backend_address_pool_name   = "pool-mytennet-acc-mytennet-individuals-service-8080-bp-8080" [90m-> null[0m[0m
2026-12-02T11:19:13.1649197Z               [31m-[0m[0m backend_http_settings_id    = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/backendHttpSettingsCollection/bp-mytennet-acc-mytennet-individuals-service-80-eef61df5ebbe76a1aa90ad984a426d86" [90m-> null[0m[0m
2026-12-02T11:19:13.1649929Z               [31m-[0m[0m backend_http_settings_name  = "bp-mytennet-acc-mytennet-individuals-service-80-eef61df5ebbe76a1aa90ad984a426d86" [90m-> null[0m[0m
2026-12-02T11:19:13.1650791Z               [31m-[0m[0m id                          = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/urlPathMaps/url-e830d9bd0010386a07d89a4c7361b5bc/pathRules/pr-mytennet-acc-mytennet-individuals-ingress-rule-0-path-0" [90m-> null[0m[0m
2026-12-02T11:19:13.1651537Z               [31m-[0m[0m name                        = "pr-mytennet-acc-mytennet-individuals-ingress-rule-0-path-0" [90m-> null[0m[0m
2026-12-02T11:19:13.1651909Z               [31m-[0m[0m paths                       = [
2026-12-02T11:19:13.1652216Z                   [31m-[0m[0m "/api/individuals*",
2026-12-02T11:19:13.1652499Z                 ] [90m-> null[0m[0m
2026-12-02T11:19:13.1652823Z                 [90m# (5 unchanged attributes hidden)[0m[0m
2026-12-02T11:19:13.1653067Z             }
2026-12-02T11:19:13.1653341Z           [31m-[0m[0m path_rule {
2026-12-02T11:19:13.1654046Z               [31m-[0m[0m backend_address_pool_id     = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/backendAddressPools/pool-mytennet-acc-mytennet-invoices-service-8080-bp-8080" [90m-> null[0m[0m
2026-12-02T11:19:13.1654787Z               [31m-[0m[0m backend_address_pool_name   = "pool-mytennet-acc-mytennet-invoices-service-8080-bp-8080" [90m-> null[0m[0m
2026-12-02T11:19:13.1655645Z               [31m-[0m[0m backend_http_settings_id    = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/backendHttpSettingsCollection/bp-mytennet-acc-mytennet-invoices-service-8080-8080-mytennet-invoices-ingress" [90m-> null[0m[0m
2026-12-02T11:19:13.1656371Z               [31m-[0m[0m backend_http_settings_name  = "bp-mytennet-acc-mytennet-invoices-service-8080-8080-mytennet-invoices-ingress" [90m-> null[0m[0m
2026-12-02T11:19:13.1657229Z               [31m-[0m[0m id                          = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/urlPathMaps/url-e830d9bd0010386a07d89a4c7361b5bc/pathRules/pr-mytennet-acc-mytennet-invoices-ingress-rule-0-path-0" [90m-> null[0m[0m
2026-12-02T11:19:13.1657887Z               [31m-[0m[0m name                        = "pr-mytennet-acc-mytennet-invoices-ingress-rule-0-path-0" [90m-> null[0m[0m
2026-12-02T11:19:13.1658243Z               [31m-[0m[0m paths                       = [
2026-12-02T11:19:13.1658547Z                   [31m-[0m[0m "/api/invoices*",
2026-12-02T11:19:13.1658829Z                 ] [90m-> null[0m[0m
2026-12-02T11:19:13.1659228Z                 [90m# (5 unchanged attributes hidden)[0m[0m
2026-12-02T11:19:13.1659469Z             }
2026-12-02T11:19:13.1659744Z           [31m-[0m[0m path_rule {
2026-12-02T11:19:13.1660474Z               [31m-[0m[0m backend_address_pool_id     = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/backendAddressPools/pool-mytennet-acc-mytennet-it-connectivity-service-8080-bp-8080" [90m-> null[0m[0m
2026-12-02T11:19:13.1661143Z               [31m-[0m[0m backend_address_pool_name   = "pool-mytennet-acc-mytennet-it-connectivity-service-8080-bp-8080" [90m-> null[0m[0m
2026-12-02T11:19:13.1662003Z               [31m-[0m[0m backend_http_settings_id    = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/backendHttpSettingsCollection/bp-mytennet-acc-mytennet-it-connectivity-servic-d58c893cf1a05d9f32a8e519a4c39e1f" [90m-> null[0m[0m
2026-12-02T11:19:13.1662737Z               [31m-[0m[0m backend_http_settings_name  = "bp-mytennet-acc-mytennet-it-connectivity-servic-d58c893cf1a05d9f32a8e519a4c39e1f" [90m-> null[0m[0m
2026-12-02T11:19:13.1663625Z               [31m-[0m[0m id                          = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/urlPathMaps/url-e830d9bd0010386a07d89a4c7361b5bc/pathRules/pr-mytennet-acc-mytennet-it-connectivity-ingress-rule-0-path-0" [90m-> null[0m[0m
2026-12-02T11:19:13.1664371Z               [31m-[0m[0m name                        = "pr-mytennet-acc-mytennet-it-connectivity-ingress-rule-0-path-0" [90m-> null[0m[0m
2026-12-02T11:19:13.1664837Z               [31m-[0m[0m paths                       = [
2026-12-02T11:19:13.1665201Z                   [31m-[0m[0m "/api/it-connectivity*",
2026-12-02T11:19:13.1665508Z                 ] [90m-> null[0m[0m
2026-12-02T11:19:13.1665820Z                 [90m# (5 unchanged attributes hidden)[0m[0m
2026-12-02T11:19:13.1666082Z             }
2026-12-02T11:19:13.1666344Z           [31m-[0m[0m path_rule {
2026-12-02T11:19:13.1667065Z               [31m-[0m[0m backend_address_pool_id     = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/backendAddressPools/pool-mytennet-acc-mytennet-logging-service-8080-bp-8080" [90m-> null[0m[0m
2026-12-02T11:19:13.1667731Z               [31m-[0m[0m backend_address_pool_name   = "pool-mytennet-acc-mytennet-logging-service-8080-bp-8080" [90m-> null[0m[0m
2026-12-02T11:19:13.1668575Z               [31m-[0m[0m backend_http_settings_id    = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/backendHttpSettingsCollection/bp-mytennet-acc-mytennet-logging-service-8080-8080-mytennet-logging-ingress" [90m-> null[0m[0m
2026-12-02T11:19:13.1669281Z               [31m-[0m[0m backend_http_settings_name  = "bp-mytennet-acc-mytennet-logging-service-8080-8080-mytennet-logging-ingress" [90m-> null[0m[0m
2026-12-02T11:19:13.1670136Z               [31m-[0m[0m id                          = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/urlPathMaps/url-e830d9bd0010386a07d89a4c7361b5bc/pathRules/pr-mytennet-acc-mytennet-logging-ingress-rule-0-path-0" [90m-> null[0m[0m
2026-12-02T11:19:13.1670788Z               [31m-[0m[0m name                        = "pr-mytennet-acc-mytennet-logging-ingress-rule-0-path-0" [90m-> null[0m[0m
2026-12-02T11:19:13.1671155Z               [31m-[0m[0m paths                       = [
2026-12-02T11:19:13.1671441Z                   [31m-[0m[0m "/api/logging*",
2026-12-02T11:19:13.1671734Z                 ] [90m-> null[0m[0m
2026-12-02T11:19:13.1672122Z                 [90m# (5 unchanged attributes hidden)[0m[0m
2026-12-02T11:19:13.1672380Z             }
2026-12-02T11:19:13.1672641Z           [31m-[0m[0m path_rule {
2026-12-02T11:19:13.1673374Z               [31m-[0m[0m backend_address_pool_id     = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/backendAddressPools/pool-mytennet-acc-mytennet-nominations-service-8080-bp-8080" [90m-> null[0m[0m
2026-12-02T11:19:13.1674051Z               [31m-[0m[0m backend_address_pool_name   = "pool-mytennet-acc-mytennet-nominations-service-8080-bp-8080" [90m-> null[0m[0m
2026-12-02T11:19:13.1674974Z               [31m-[0m[0m backend_http_settings_id    = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/backendHttpSettingsCollection/bp-mytennet-acc-mytennet-nominations-service-80-40cdce8ebb63570145f88262b2e2a36e" [90m-> null[0m[0m
2026-12-02T11:19:13.1675725Z               [31m-[0m[0m backend_http_settings_name  = "bp-mytennet-acc-mytennet-nominations-service-80-40cdce8ebb63570145f88262b2e2a36e" [90m-> null[0m[0m
2026-12-02T11:19:13.1676599Z               [31m-[0m[0m id                          = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/urlPathMaps/url-e830d9bd0010386a07d89a4c7361b5bc/pathRules/pr-mytennet-acc-mytennet-nominations-ingress-rule-0-path-0" [90m-> null[0m[0m
2026-12-02T11:19:13.1677320Z               [31m-[0m[0m name                        = "pr-mytennet-acc-mytennet-nominations-ingress-rule-0-path-0" [90m-> null[0m[0m
2026-12-02T11:19:13.1677694Z               [31m-[0m[0m paths                       = [
2026-12-02T11:19:13.1677987Z                   [31m-[0m[0m "/api/nominations*",
2026-12-02T11:19:13.1678281Z                 ] [90m-> null[0m[0m
2026-12-02T11:19:13.1678591Z                 [90m# (5 unchanged attributes hidden)[0m[0m
2026-12-02T11:19:13.1678849Z             }
2026-12-02T11:19:13.1679107Z           [31m-[0m[0m path_rule {
2026-12-02T11:19:13.1679842Z               [31m-[0m[0m backend_address_pool_id     = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/backendAddressPools/pool-mytennet-acc-mytennet-nominations-jms-service-8080-bp-8080" [90m-> null[0m[0m
2026-12-02T11:19:13.1680528Z               [31m-[0m[0m backend_address_pool_name   = "pool-mytennet-acc-mytennet-nominations-jms-service-8080-bp-8080" [90m-> null[0m[0m
2026-12-02T11:19:13.1681394Z               [31m-[0m[0m backend_http_settings_id    = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/backendHttpSettingsCollection/bp-mytennet-acc-mytennet-nominations-jms-servic-d87319ae407cf4d6bb5a0df83d83e5ed" [90m-> null[0m[0m
2026-12-02T11:19:13.1682128Z               [31m-[0m[0m backend_http_settings_name  = "bp-mytennet-acc-mytennet-nominations-jms-servic-d87319ae407cf4d6bb5a0df83d83e5ed" [90m-> null[0m[0m
2026-12-02T11:19:13.1683006Z               [31m-[0m[0m id                          = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/urlPathMaps/url-e830d9bd0010386a07d89a4c7361b5bc/pathRules/pr-mytennet-acc-mytennet-nominations-jms-ingress-rule-0-path-0" [90m-> null[0m[0m
2026-12-02T11:19:13.1683678Z               [31m-[0m[0m name                        = "pr-mytennet-acc-mytennet-nominations-jms-ingress-rule-0-path-0" [90m-> null[0m[0m
2026-12-02T11:19:13.1684039Z               [31m-[0m[0m paths                       = [
2026-12-02T11:19:13.1684353Z                   [31m-[0m[0m "/api/nominations-jms*",
2026-12-02T11:19:13.1684751Z                 ] [90m-> null[0m[0m
2026-12-02T11:19:13.1685162Z                 [90m# (5 unchanged attributes hidden)[0m[0m
2026-12-02T11:19:13.1685403Z             }
2026-12-02T11:19:13.1685675Z           [31m-[0m[0m path_rule {
2026-12-02T11:19:13.1686415Z               [31m-[0m[0m backend_address_pool_id     = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/backendAddressPools/pool-mytennet-acc-mytennet-notifications-service-8080-bp-8080" [90m-> null[0m[0m
2026-12-02T11:19:13.1687074Z               [31m-[0m[0m backend_address_pool_name   = "pool-mytennet-acc-mytennet-notifications-service-8080-bp-8080" [90m-> null[0m[0m
2026-12-02T11:19:13.1687937Z               [31m-[0m[0m backend_http_settings_id    = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/backendHttpSettingsCollection/bp-mytennet-acc-mytennet-notifications-service--bc1b3aee8163516ae0ab34d0bf618a27" [90m-> null[0m[0m
2026-12-02T11:19:13.1688674Z               [31m-[0m[0m backend_http_settings_name  = "bp-mytennet-acc-mytennet-notifications-service--bc1b3aee8163516ae0ab34d0bf618a27" [90m-> null[0m[0m
2026-12-02T11:19:13.1689538Z               [31m-[0m[0m id                          = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/urlPathMaps/url-e830d9bd0010386a07d89a4c7361b5bc/pathRules/pr-mytennet-acc-mytennet-notifications-ingress-rule-0-path-0" [90m-> null[0m[0m
2026-12-02T11:19:13.1690282Z               [31m-[0m[0m name                        = "pr-mytennet-acc-mytennet-notifications-ingress-rule-0-path-0" [90m-> null[0m[0m
2026-12-02T11:19:13.1690637Z               [31m-[0m[0m paths                       = [
2026-12-02T11:19:13.1690949Z                   [31m-[0m[0m "/api/notifications*",
2026-12-02T11:19:13.1691234Z                 ] [90m-> null[0m[0m
2026-12-02T11:19:13.1691555Z                 [90m# (5 unchanged attributes hidden)[0m[0m
2026-12-02T11:19:13.1691812Z             }
2026-12-02T11:19:13.1692071Z           [31m-[0m[0m path_rule {
2026-12-02T11:19:13.1692791Z               [31m-[0m[0m backend_address_pool_id     = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/backendAddressPools/pool-mytennet-acc-mytennet-onboarding-service-8080-bp-8080" [90m-> null[0m[0m
2026-12-02T11:19:13.1693462Z               [31m-[0m[0m backend_address_pool_name   = "pool-mytennet-acc-mytennet-onboarding-service-8080-bp-8080" [90m-> null[0m[0m
2026-12-02T11:19:13.1694318Z               [31m-[0m[0m backend_http_settings_id    = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/backendHttpSettingsCollection/bp-mytennet-acc-mytennet-onboarding-service-808-5f8db96c27259cfba08ad30efb830643" [90m-> null[0m[0m
2026-12-02T11:19:13.1695114Z               [31m-[0m[0m backend_http_settings_name  = "bp-mytennet-acc-mytennet-onboarding-service-808-5f8db96c27259cfba08ad30efb830643" [90m-> null[0m[0m
2026-12-02T11:19:13.1695984Z               [31m-[0m[0m id                          = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/urlPathMaps/url-e830d9bd0010386a07d89a4c7361b5bc/pathRules/pr-mytennet-acc-mytennet-onboarding-ingress-rule-0-path-0" [90m-> null[0m[0m
2026-12-02T11:19:13.1696647Z               [31m-[0m[0m name                        = "pr-mytennet-acc-mytennet-onboarding-ingress-rule-0-path-0" [90m-> null[0m[0m
2026-12-02T11:19:13.1697015Z               [31m-[0m[0m paths                       = [
2026-12-02T11:19:13.1697306Z                   [31m-[0m[0m "/api/onboarding*",
2026-12-02T11:19:13.1697605Z                 ] [90m-> null[0m[0m
2026-12-02T11:19:13.1697986Z                 [90m# (5 unchanged attributes hidden)[0m[0m
2026-12-02T11:19:13.1698242Z             }
2026-12-02T11:19:13.1698498Z           [31m-[0m[0m path_rule {
2026-12-02T11:19:13.1699239Z               [31m-[0m[0m backend_address_pool_id     = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/backendAddressPools/pool-mytennet-acc-mytennet-planned-outages-service-8080-bp-8080" [90m-> null[0m[0m
2026-12-02T11:19:13.1699918Z               [31m-[0m[0m backend_address_pool_name   = "pool-mytennet-acc-mytennet-planned-outages-service-8080-bp-8080" [90m-> null[0m[0m
2026-12-02T11:19:13.1700772Z               [31m-[0m[0m backend_http_settings_id    = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/backendHttpSettingsCollection/bp-mytennet-acc-mytennet-planned-outages-servic-c3162aa73c0ef9db7a8dab9f05e3c8ce" [90m-> null[0m[0m
2026-12-02T11:19:13.1701508Z               [31m-[0m[0m backend_http_settings_name  = "bp-mytennet-acc-mytennet-planned-outages-servic-c3162aa73c0ef9db7a8dab9f05e3c8ce" [90m-> null[0m[0m
2026-12-02T11:19:13.1702383Z               [31m-[0m[0m id                          = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/urlPathMaps/url-e830d9bd0010386a07d89a4c7361b5bc/pathRules/pr-mytennet-acc-mytennet-planned-outages-ingress-rule-0-path-0" [90m-> null[0m[0m
2026-12-02T11:19:13.1703112Z               [31m-[0m[0m name                        = "pr-mytennet-acc-mytennet-planned-outages-ingress-rule-0-path-0" [90m-> null[0m[0m
2026-12-02T11:19:13.1703487Z               [31m-[0m[0m paths                       = [
2026-12-02T11:19:13.1703783Z                   [31m-[0m[0m "/api/planned-outages*",
2026-12-02T11:19:13.1704086Z                 ] [90m-> null[0m[0m
2026-12-02T11:19:13.1704392Z                 [90m# (5 unchanged attributes hidden)[0m[0m
2026-12-02T11:19:13.1704724Z             }
2026-12-02T11:19:13.1704983Z           [31m-[0m[0m path_rule {
2026-12-02T11:19:13.1705710Z               [31m-[0m[0m backend_address_pool_id     = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/backendAddressPools/pool-mytennet-acc-mytennet-support-service-8080-bp-8080" [90m-> null[0m[0m
2026-12-02T11:19:13.1706371Z               [31m-[0m[0m backend_address_pool_name   = "pool-mytennet-acc-mytennet-support-service-8080-bp-8080" [90m-> null[0m[0m
2026-12-02T11:19:13.1707219Z               [31m-[0m[0m backend_http_settings_id    = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/backendHttpSettingsCollection/bp-mytennet-acc-mytennet-support-service-8080-8080-mytennet-support-ingress" [90m-> null[0m[0m
2026-12-02T11:19:13.1707935Z               [31m-[0m[0m backend_http_settings_name  = "bp-mytennet-acc-mytennet-support-service-8080-8080-mytennet-support-ingress" [90m-> null[0m[0m
2026-12-02T11:19:13.1708790Z               [31m-[0m[0m id                          = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/urlPathMaps/url-e830d9bd0010386a07d89a4c7361b5bc/pathRules/pr-mytennet-acc-mytennet-support-ingress-rule-0-path-0" [90m-> null[0m[0m
2026-12-02T11:19:13.1709435Z               [31m-[0m[0m name                        = "pr-mytennet-acc-mytennet-support-ingress-rule-0-path-0" [90m-> null[0m[0m
2026-12-02T11:19:13.1709784Z               [31m-[0m[0m paths                       = [
2026-12-02T11:19:13.1710089Z                   [31m-[0m[0m "/api/support*",
2026-12-02T11:19:13.1710369Z                 ] [90m-> null[0m[0m
2026-12-02T11:19:13.1710688Z                 [90m# (5 unchanged attributes hidden)[0m[0m
2026-12-02T11:19:13.1711004Z             }
2026-12-02T11:19:13.1711282Z           [31m-[0m[0m path_rule {
2026-12-02T11:19:13.1712014Z               [31m-[0m[0m backend_address_pool_id     = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/backendAddressPools/pool-mytennet-acc-mytennet-system-responsibilities-service-8080-bp-8080" [90m-> null[0m[0m
2026-12-02T11:19:13.1712715Z               [31m-[0m[0m backend_address_pool_name   = "pool-mytennet-acc-mytennet-system-responsibilities-service-8080-bp-8080" [90m-> null[0m[0m
2026-12-02T11:19:13.1713588Z               [31m-[0m[0m backend_http_settings_id    = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/backendHttpSettingsCollection/bp-mytennet-acc-mytennet-system-responsibilitie-968dd1a3d9e269990148be3d8d581cf2" [90m-> null[0m[0m
2026-12-02T11:19:13.1714324Z               [31m-[0m[0m backend_http_settings_name  = "bp-mytennet-acc-mytennet-system-responsibilitie-968dd1a3d9e269990148be3d8d581cf2" [90m-> null[0m[0m
2026-12-02T11:19:13.1715288Z               [31m-[0m[0m id                          = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/urlPathMaps/url-e830d9bd0010386a07d89a4c7361b5bc/pathRules/pr-mytennet-acc-mytennet-system-responsibilities-ingress-rule-0-path-0" [90m-> null[0m[0m
2026-12-02T11:19:13.1716052Z               [31m-[0m[0m name                        = "pr-mytennet-acc-mytennet-system-responsibilities-ingress-rule-0-path-0" [90m-> null[0m[0m
2026-12-02T11:19:13.1716426Z               [31m-[0m[0m paths                       = [
2026-12-02T11:19:13.1716751Z                   [31m-[0m[0m "/api/system-responsibilities*",
2026-12-02T11:19:13.1717047Z                 ] [90m-> null[0m[0m
2026-12-02T11:19:13.1717370Z                 [90m# (5 unchanged attributes hidden)[0m[0m
2026-12-02T11:19:13.1717613Z             }
2026-12-02T11:19:13.1717891Z           [31m-[0m[0m path_rule {
2026-12-02T11:19:13.1718623Z               [31m-[0m[0m backend_address_pool_id     = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/backendAddressPools/pool-mytennet-acc-mytennet-task-management-service-8080-bp-8080" [90m-> null[0m[0m
2026-12-02T11:19:13.1719308Z               [31m-[0m[0m backend_address_pool_name   = "pool-mytennet-acc-mytennet-task-management-service-8080-bp-8080" [90m-> null[0m[0m
2026-12-02T11:19:13.1720166Z               [31m-[0m[0m backend_http_settings_id    = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/backendHttpSettingsCollection/bp-mytennet-acc-mytennet-task-management-servic-5c71eb21401af87cadc18dc1993ef4f6" [90m-> null[0m[0m
2026-12-02T11:19:13.1720881Z               [31m-[0m[0m backend_http_settings_name  = "bp-mytennet-acc-mytennet-task-management-servic-5c71eb21401af87cadc18dc1993ef4f6" [90m-> null[0m[0m
2026-12-02T11:19:13.1721759Z               [31m-[0m[0m id                          = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/urlPathMaps/url-e830d9bd0010386a07d89a4c7361b5bc/pathRules/pr-mytennet-acc-mytennet-task-management-ingress-rule-0-path-0" [90m-> null[0m[0m
2026-12-02T11:19:13.1722430Z               [31m-[0m[0m name                        = "pr-mytennet-acc-mytennet-task-management-ingress-rule-0-path-0" [90m-> null[0m[0m
2026-12-02T11:19:13.1722806Z               [31m-[0m[0m paths                       = [
2026-12-02T11:19:13.1723106Z                   [31m-[0m[0m "/api/task-management*",
2026-12-02T11:19:13.1723408Z                 ] [90m-> null[0m[0m
2026-12-02T11:19:13.1723820Z                 [90m# (5 unchanged attributes hidden)[0m[0m
2026-12-02T11:19:13.1724076Z             }
2026-12-02T11:19:13.1724333Z           [31m-[0m[0m path_rule {
2026-12-02T11:19:13.1725145Z               [31m-[0m[0m backend_address_pool_id     = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/backendAddressPools/pool-mytennet-acc-mytennet-task-management-service-8080-bp-8080" [90m-> null[0m[0m
2026-12-02T11:19:13.1725827Z               [31m-[0m[0m backend_address_pool_name   = "pool-mytennet-acc-mytennet-task-management-service-8080-bp-8080" [90m-> null[0m[0m
2026-12-02T11:19:13.1726688Z               [31m-[0m[0m backend_http_settings_id    = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/backendHttpSettingsCollection/bp-mytennet-acc-mytennet-task-management-servic-8e745a1745862048be1138704a3ad6fd" [90m-> null[0m[0m
2026-12-02T11:19:13.1727420Z               [31m-[0m[0m backend_http_settings_name  = "bp-mytennet-acc-mytennet-task-management-servic-8e745a1745862048be1138704a3ad6fd" [90m-> null[0m[0m
2026-12-02T11:19:13.1728326Z               [31m-[0m[0m id                          = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/urlPathMaps/url-e830d9bd0010386a07d89a4c7361b5bc/pathRules/pr-mytennet-acc-mytennet-task-management-tasks-ingress-rule-0-path-0" [90m-> null[0m[0m
2026-12-02T11:19:13.1729066Z               [31m-[0m[0m name                        = "pr-mytennet-acc-mytennet-task-management-tasks-ingress-rule-0-path-0" [90m-> null[0m[0m
2026-12-02T11:19:13.1729456Z               [31m-[0m[0m paths                       = [
2026-12-02T11:19:13.1729744Z                   [31m-[0m[0m "/api/tasks*",
2026-12-02T11:19:13.1730037Z                 ] [90m-> null[0m[0m
2026-12-02T11:19:13.1730346Z                 [90m# (5 unchanged attributes hidden)[0m[0m
2026-12-02T11:19:13.1730605Z             }
2026-12-02T11:19:13.1730864Z           [31m-[0m[0m path_rule {
2026-12-02T11:19:13.1731581Z               [31m-[0m[0m backend_address_pool_id     = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/backendAddressPools/pool-mytennet-acc-mytennet-vod-service-8080-bp-8080" [90m-> null[0m[0m
2026-12-02T11:19:13.1732241Z               [31m-[0m[0m backend_address_pool_name   = "pool-mytennet-acc-mytennet-vod-service-8080-bp-8080" [90m-> null[0m[0m
2026-12-02T11:19:13.1733070Z               [31m-[0m[0m backend_http_settings_id    = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/backendHttpSettingsCollection/bp-mytennet-acc-mytennet-vod-service-8080-8080-mytennet-vod-ingress" [90m-> null[0m[0m
2026-12-02T11:19:13.1733769Z               [31m-[0m[0m backend_http_settings_name  = "bp-mytennet-acc-mytennet-vod-service-8080-8080-mytennet-vod-ingress" [90m-> null[0m[0m
2026-12-02T11:19:13.1734698Z               [31m-[0m[0m id                          = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGateways/appgw-nl-myte1-acc-euw-aks-001/urlPathMaps/url-e830d9bd0010386a07d89a4c7361b5bc/pathRules/pr-mytennet-acc-mytennet-vod-ingress-rule-0-path-0" [90m-> null[0m[0m
2026-12-02T11:19:13.1735347Z               [31m-[0m[0m name                        = "pr-mytennet-acc-mytennet-vod-ingress-rule-0-path-0" [90m-> null[0m[0m
2026-12-02T11:19:13.1735700Z               [31m-[0m[0m paths                       = [
2026-12-02T11:19:13.1735996Z                   [31m-[0m[0m "/api/vod*",
2026-12-02T11:19:13.1736275Z                 ] [90m-> null[0m[0m
2026-12-02T11:19:13.1736594Z                 [90m# (5 unchanged attributes hidden)[0m[0m
2026-12-02T11:19:13.1736914Z             }
2026-12-02T11:19:13.1737135Z         }
2026-12-02T11:19:13.1737214Z 
2026-12-02T11:19:13.1737516Z         [90m# (77 unchanged blocks hidden)[0m[0m
2026-12-02T11:19:13.1737755Z     }
2026-12-02T11:19:13.1737850Z 
2026-12-02T11:19:13.1738175Z [1m  # module.aks.azurerm_key_vault.keyvault[0][0m will be updated in-place
2026-12-02T11:19:13.1738554Z [0m  [33m~[0m[0m resource "azurerm_key_vault" "keyvault" {
2026-12-02T11:19:13.1738971Z         id                              = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.KeyVault/vaults/kvnlmyte1accuwaks001"
2026-12-02T11:19:13.1739338Z         name                            = "kvnlmyte1accuwaks001"
2026-12-02T11:19:13.1739699Z       [33m~[0m[0m public_network_access_enabled   = true [33m->[0m[0m false
2026-12-02T11:19:13.1740076Z       [33m~[0m[0m tags                            = {
2026-12-02T11:19:13.1740348Z             "ApplicationName"      = "MyTenneT"
2026-12-02T11:19:13.1740626Z             "ApproverContact"      = "coos.walinga@tennet.eu"
2026-12-02T11:19:13.1740925Z             "BusinessContact"      = "carry.block@tennet.eu"
2026-12-02T11:19:13.1741311Z           [33m~[0m[0m "BusinessLevel"        = "non-critical" [33m->[0m[0m "Non-critical"
2026-12-02T11:19:13.1741624Z             "BusinessUnit"         = "BTO-SM-CA"
2026-12-02T11:19:13.1741957Z             "CMDB-ID"              = "BA00098"
2026-12-02T11:19:13.1742233Z             "CostCentre"           = "I-1000110-13-07-01"
2026-12-02T11:19:13.1742493Z             "CreatedBy"            = "terraform"
2026-12-02T11:19:13.1742767Z             "DataClassification"   = "C3 I3 A3"
2026-12-02T11:19:13.1743026Z             "DateCreated"          = "01-08-2025"
2026-12-02T11:19:13.1743303Z             "DisasterRecovery"     = "false"
2026-12-02T11:19:13.1743564Z             "Environment"          = "Acceptance"
2026-12-02T11:19:13.1743849Z             "IaaSUpdateSchedule"   = "1month3wednesday"
2026-12-02T11:19:13.1744133Z             "OperationsCommitment" = "MCP_RUN"
2026-12-02T11:19:13.1744431Z             "OperationsContact"    = "team.thechallengers@tennet.eu"
2026-12-02T11:19:13.1744785Z             "OrgCode"              = "Ten"
2026-12-02T11:19:13.1745058Z             "Owner"                = "emma.van.der.veen@tennet.eu"
2026-12-02T11:19:13.1745430Z           [31m-[0m[0m "OwnerEmail"           = "emma.van.der.veen@tennet.eu" [90m-> null[0m[0m
2026-12-02T11:19:13.1745747Z             "RegionName"           = "Netherlands"
2026-12-02T11:19:13.1746021Z             "ServiceClass"         = "Bronze"
2026-12-02T11:19:13.1746282Z             "ServiceType"          = "CPS.MSA.24004.001"
2026-12-02T11:19:13.1746557Z             "SolutionGroup"        = "CAP MCP"
2026-12-02T11:19:13.1746812Z             "UnitCode"             = "CPS.MSA.24003.001"
2026-12-02T11:19:13.1747083Z             "Workload"             = "MyTenneT-acc1"
2026-12-02T11:19:13.1747351Z             "module"               = "azure-kubernetes-service"
2026-12-02T11:19:13.1747604Z         }
2026-12-02T11:19:13.1747889Z         [90m# (13 unchanged attributes hidden)[0m[0m
2026-12-02T11:19:13.1748020Z 
2026-12-02T11:19:13.1748280Z       [33m~[0m[0m network_acls {
2026-12-02T11:19:13.1748625Z           [33m~[0m[0m default_action             = "Allow" [33m->[0m[0m "Deny"
2026-12-02T11:19:13.1748960Z             [90m# (3 unchanged attributes hidden)[0m[0m
2026-12-02T11:19:13.1749218Z         }
2026-12-02T11:19:13.1749417Z     }
2026-12-02T11:19:13.1749511Z 
2026-12-02T11:19:13.1749855Z [1m  # module.aks.azurerm_key_vault_certificate.appgw_cert[0m will be updated in-place
2026-12-02T11:19:13.1750266Z [0m  [33m~[0m[0m resource "azurerm_key_vault_certificate" "appgw_cert" {
2026-12-02T11:19:13.1750666Z         id                              = "https://kvnlmyte1accuwaks001.vault.azure.net/certificates/appgw-nl-myte1-acc-euw-aks-001/80c440e590fb4074b5bbf1a3f3b06ef1"
2026-12-02T11:19:13.1751127Z         name                            = "appgw-nl-myte1-acc-euw-aks-001"
2026-12-02T11:19:13.1751435Z       [33m~[0m[0m tags                            = {
2026-12-02T11:19:13.1751797Z           [31m-[0m[0m "ApproverContact"   = "coos.walinga@tennet.eu" [90m-> null[0m[0m
2026-12-02T11:19:13.1752190Z           [31m-[0m[0m "BusinessContact"   = "nick.spierings@tennet.eu" [90m-> null[0m[0m
2026-12-02T11:19:13.1752615Z           [31m-[0m[0m "OperationsContact" = "team.thechallengers@tennet.eu" [90m-> null[0m[0m
2026-12-02T11:19:13.1752899Z         }
2026-12-02T11:19:13.1753179Z         [90m# (11 unchanged attributes hidden)[0m[0m
2026-12-02T11:19:13.1753309Z 
2026-12-02T11:19:13.1753581Z         [90m# (1 unchanged block hidden)[0m[0m
2026-12-02T11:19:13.1753827Z     }
2026-12-02T11:19:13.1753907Z 
2026-12-02T11:19:13.1754247Z [1m  # module.aks.azurerm_kubernetes_cluster.aks[0m will be updated in-place
2026-12-02T11:19:13.1754690Z [0m  [33m~[0m[0m resource "azurerm_kubernetes_cluster" "aks" {
2026-12-02T11:19:13.1755169Z         id                                  = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.ContainerService/managedClusters/aks-nl-myte1-acc-euw-aks-001"
2026-12-02T11:19:13.1755702Z       [33m~[0m[0m kubernetes_version                  = "1.33.13" [33m->[0m[0m "1.34.11"
2026-12-02T11:19:13.1756006Z         name                                = "aks-nl-myte1-acc-euw-aks-001"
2026-12-02T11:19:13.1756450Z       [33m~[0m[0m run_command_enabled                 = true [33m->[0m[0m false
2026-12-02T11:19:13.1756768Z       [33m~[0m[0m tags                                = {
2026-12-02T11:19:13.1757037Z             "ApplicationName"      = "MyTenneT"
2026-12-02T11:19:13.1757317Z             "ApproverContact"      = "coos.walinga@tennet.eu"
2026-12-02T11:19:13.1757613Z             "BusinessContact"      = "carry.block@tennet.eu"
2026-12-02T11:19:13.1757972Z           [33m~[0m[0m "BusinessLevel"        = "non-critical" [33m->[0m[0m "Non-critical"
2026-12-02T11:19:13.1758280Z             "BusinessUnit"         = "BTO-SM-CA"
2026-12-02T11:19:13.1758531Z             "CMDB-ID"              = "BA00098"
2026-12-02T11:19:13.1758803Z             "CostCentre"           = "I-1000110-13-07-01"
2026-12-02T11:19:13.1759064Z             "CreatedBy"            = "terraform"
2026-12-02T11:19:13.1759331Z             "DataClassification"   = "C3 I3 A3"
2026-12-02T11:19:13.1759593Z             "DateCreated"          = "01-08-2025"
2026-12-02T11:19:13.1759864Z             "DisasterRecovery"     = "false"
2026-12-02T11:19:13.1760118Z             "Environment"          = "Acceptance"
2026-12-02T11:19:13.1760400Z             "IaaSUpdateSchedule"   = "1month3wednesday"
2026-12-02T11:19:13.1760759Z           [33m~[0m[0m "OperationsCommitment" = "MCP_STACK" [33m->[0m[0m "MCP_RUN"
2026-12-02T11:19:13.1761086Z             "OperationsContact"    = "team.thechallengers@tennet.eu"
2026-12-02T11:19:13.1761444Z           [33m~[0m[0m "OrgCode"              = "ten" [33m->[0m[0m "Ten"
2026-12-02T11:19:13.1761725Z             "Owner"                = "emma.van.der.veen@tennet.eu"
2026-12-02T11:19:13.1762110Z           [31m-[0m[0m "OwnerEmail"           = "emma.van.der.veen@tennet.eu" [90m-> null[0m[0m
2026-12-02T11:19:13.1762402Z             "RegionName"           = "Netherlands"
2026-12-02T11:19:13.1762669Z             "ServiceClass"         = "Bronze"
2026-12-02T11:19:13.1762932Z             "ServiceType"          = "CPS.MSA.24004.001"
2026-12-02T11:19:13.1763208Z             "SolutionGroup"        = "CAP MCP"
2026-12-02T11:19:13.1763464Z             "UnitCode"             = "CPS.MSA.24003.001"
2026-12-02T11:19:13.1763736Z             "Workload"             = "MyTenneT-acc1"
2026-12-02T11:19:13.1764001Z             "module"               = "azure-kubernetes-service"
2026-12-02T11:19:13.1764249Z         }
2026-12-02T11:19:13.1764599Z         [90m# (37 unchanged attributes hidden)[0m[0m
2026-12-02T11:19:13.1764732Z 
2026-12-02T11:19:13.1765088Z       [33m~[0m[0m default_node_pool {
2026-12-02T11:19:13.1765356Z             name                          = "system"
2026-12-02T11:19:13.1765693Z           [33m~[0m[0m orchestrator_version          = "1.33.13" [33m->[0m[0m "1.34.11"
2026-12-02T11:19:13.1766026Z           [33m~[0m[0m tags                          = {
2026-12-02T11:19:13.1766276Z                 "ApplicationName"      = "MyTenneT"
2026-12-02T11:19:13.1766571Z                 "ApproverContact"      = "coos.walinga@tennet.eu"
2026-12-02T11:19:13.1766968Z               [33m~[0m[0m "BusinessContact"      = "nick.spierings@tennet.eu" [33m->[0m[0m "carry.block@tennet.eu"
2026-12-02T11:19:13.1767393Z               [33m~[0m[0m "BusinessLevel"        = "non-critical" [33m->[0m[0m "Non-critical"
2026-12-02T11:19:13.1767701Z                 "BusinessUnit"         = "BTO-SM-CA"
2026-12-02T11:19:13.1768036Z               [33m~[0m[0m "CMDB-ID"              = "APP0495" [33m->[0m[0m "BA00098"
2026-12-02T11:19:13.1768340Z                 "CostCentre"           = "I-1000110-13-07-01"
2026-12-02T11:19:13.1768605Z                 "CreatedBy"            = "terraform"
2026-12-02T11:19:13.1768874Z                 "DataClassification"   = "C3 I3 A3"
2026-12-02T11:19:13.1769133Z                 "DateCreated"          = "01-08-2025"
2026-12-02T11:19:13.1769412Z                 "DisasterRecovery"     = "false"
2026-12-02T11:19:13.1769743Z                 "Environment"          = "Acceptance"
2026-12-02T11:19:13.1770033Z                 "IaaSUpdateSchedule"   = "1month3wednesday"
2026-12-02T11:19:13.1770392Z               [33m~[0m[0m "OperationsCommitment" = "MCP_STACK" [33m->[0m[0m "MCP_RUN"
2026-12-02T11:19:13.1770719Z                 "OperationsContact"    = "team.thechallengers@tennet.eu"
2026-12-02T11:19:13.1771065Z               [33m~[0m[0m "OrgCode"              = "ten" [33m->[0m[0m "Ten"
2026-12-02T11:19:13.1771365Z                 "Owner"                = "emma.van.der.veen@tennet.eu"
2026-12-02T11:19:13.1771811Z               [31m-[0m[0m "OwnerEmail"           = "coos.walinga@tennet.eu,nick.spierings@tennet.eu,emma.van.der.veen@tennet.eu" [90m-> null[0m[0m
2026-12-02T11:19:13.1772167Z                 "RegionName"           = "Netherlands"
2026-12-02T11:19:13.1772434Z                 "ServiceClass"         = "Bronze"
2026-12-02T11:19:13.1772692Z                 "ServiceType"          = "CPS.MSA.24004.001"
2026-12-02T11:19:13.1772969Z                 "SolutionGroup"        = "CAP MCP"
2026-12-02T11:19:13.1773224Z                 "UnitCode"             = "CPS.MSA.24003.001"
2026-12-02T11:19:13.1773497Z                 "Workload"             = "MyTenneT-acc1"
2026-12-02T11:19:13.1773760Z                 "module"               = "azure-kubernetes-service"
2026-12-02T11:19:13.1774016Z             }
2026-12-02T11:19:13.1774305Z             [90m# (30 unchanged attributes hidden)[0m[0m
2026-12-02T11:19:13.1774434Z 
2026-12-02T11:19:13.1774793Z             [90m# (1 unchanged block hidden)[0m[0m
2026-12-02T11:19:13.1775048Z         }
2026-12-02T11:19:13.1775126Z 
2026-12-02T11:19:13.1775395Z       [33m~[0m[0m oms_agent {
2026-12-02T11:19:13.1775735Z           [31m-[0m[0m msi_auth_for_monitoring_enabled = true [90m-> null[0m[0m
2026-12-02T11:19:13.1776097Z             [90m# (2 unchanged attributes hidden)[0m[0m
2026-12-02T11:19:13.1776336Z         }
2026-12-02T11:19:13.1776428Z 
2026-12-02T11:19:13.1776704Z         [90m# (13 unchanged blocks hidden)[0m[0m
2026-12-02T11:19:13.1776962Z     }
2026-12-02T11:19:13.1777041Z 
2026-12-02T11:19:13.1777407Z [1m  # module.aks.azurerm_kubernetes_cluster_node_pool.nodepool[0][0m will be updated in-place
2026-12-02T11:19:13.1777809Z [0m  [33m~[0m[0m resource "azurerm_kubernetes_cluster_node_pool" "nodepool" {
2026-12-02T11:19:13.1778328Z         id                            = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.ContainerService/managedClusters/aks-nl-myte1-acc-euw-aks-001/agentPools/pool001"
2026-12-02T11:19:13.1778815Z         name                          = "pool001"
2026-12-02T11:19:13.1779164Z       [33m~[0m[0m orchestrator_version          = "1.33.12" [33m->[0m[0m "1.34.11"
2026-12-02T11:19:13.1779502Z       [33m~[0m[0m tags                          = {
2026-12-02T11:19:13.1779754Z             "ApplicationName"      = "MyTenneT"
2026-12-02T11:19:13.1780043Z             "ApproverContact"      = "coos.walinga@tennet.eu"
2026-12-02T11:19:13.1780440Z           [33m~[0m[0m "BusinessContact"      = "nick.spierings@tennet.eu" [33m->[0m[0m "carry.block@tennet.eu"
2026-12-02T11:19:13.1780864Z           [33m~[0m[0m "BusinessLevel"        = "non-critical" [33m->[0m[0m "Non-critical"
2026-12-02T11:19:13.1781173Z             "BusinessUnit"         = "BTO-SM-CA"
2026-12-02T11:19:13.1781504Z           [33m~[0m[0m "CMDB-ID"              = "APP0495" [33m->[0m[0m "BA00098"
2026-12-02T11:19:13.1781803Z             "CostCentre"           = "I-1000110-13-07-01"
2026-12-02T11:19:13.1782070Z             "CreatedBy"            = "terraform"
2026-12-02T11:19:13.1782345Z             "DataClassification"   = "C3 I3 A3"
2026-12-02T11:19:13.1782601Z             "DateCreated"          = "01-08-2025"
2026-12-02T11:19:13.1782869Z             "DisasterRecovery"     = "false"
2026-12-02T11:19:13.1783126Z             "Environment"          = "Acceptance"
2026-12-02T11:19:13.1783406Z             "IaaSUpdateSchedule"   = "1month3wednesday"
2026-12-02T11:19:13.1783830Z           [33m~[0m[0m "OperationsCommitment" = "MCP_STACK" [33m->[0m[0m "MCP_RUN"
2026-12-02T11:19:13.1784161Z             "OperationsContact"    = "team.thechallengers@tennet.eu"
2026-12-02T11:19:13.1784505Z           [33m~[0m[0m "OrgCode"              = "ten" [33m->[0m[0m "Ten"
2026-12-02T11:19:13.1784867Z             "Owner"                = "emma.van.der.veen@tennet.eu"
2026-12-02T11:19:13.1785308Z           [31m-[0m[0m "OwnerEmail"           = "coos.walinga@tennet.eu,nick.spierings@tennet.eu,emma.van.der.veen@tennet.eu" [90m-> null[0m[0m
2026-12-02T11:19:13.1785670Z             "RegionName"           = "Netherlands"
2026-12-02T11:19:13.1785922Z             "ServiceClass"         = "Bronze"
2026-12-02T11:19:13.1786198Z             "ServiceType"          = "CPS.MSA.24004.001"
2026-12-02T11:19:13.1786478Z             "SolutionGroup"        = "CAP MCP"
2026-12-02T11:19:13.1786737Z             "UnitCode"             = "CPS.MSA.24003.001"
2026-12-02T11:19:13.1787016Z             "Workload"             = "MyTenneT-acc1"
2026-12-02T11:19:13.1787287Z             "module"               = "azure-kubernetes-service"
2026-12-02T11:19:13.1787542Z         }
2026-12-02T11:19:13.1787827Z         [90m# (31 unchanged attributes hidden)[0m[0m
2026-12-02T11:19:13.1787960Z 
2026-12-02T11:19:13.1788237Z         [90m# (1 unchanged block hidden)[0m[0m
2026-12-02T11:19:13.1788488Z     }
2026-12-02T11:19:13.1788566Z 
2026-12-02T11:19:13.1788920Z [1m  # module.aks.azurerm_log_analytics_workspace.law_aks[0][0m will be updated in-place
2026-12-02T11:19:13.1789311Z [0m  [33m~[0m[0m resource "azurerm_log_analytics_workspace" "law_aks" {
2026-12-02T11:19:13.1789798Z         id                                      = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.OperationalInsights/workspaces/law-nl-myte1-acc-euw-aks-001"
2026-12-02T11:19:13.1790190Z         name                                    = "law-nl-myte1-acc-euw-aks-001"
2026-12-02T11:19:13.1813919Z       [33m~[0m[0m tags                                    = {
2026-12-02T11:19:13.1814222Z             "ApplicationName"      = "MyTenneT"
2026-12-02T11:19:13.1814700Z             "ApproverContact"      = "coos.walinga@tennet.eu"
2026-12-02T11:19:13.1814992Z             "BusinessContact"      = "carry.block@tennet.eu"
2026-12-02T11:19:13.1815383Z           [33m~[0m[0m "BusinessLevel"        = "non-critical" [33m->[0m[0m "Non-critical"
2026-12-02T11:19:13.1815682Z             "BusinessUnit"         = "BTO-SM-CA"
2026-12-02T11:19:13.1815949Z             "CMDB-ID"              = "BA00098"
2026-12-02T11:19:13.1816447Z             "CostCentre"           = "I-1000110-13-07-01"
2026-12-02T11:19:13.1816730Z             "CreatedBy"            = "terraform"
2026-12-02T11:19:13.1816987Z             "DataClassification"   = "C3 I3 A3"
2026-12-02T11:19:13.1817262Z             "DateCreated"          = "01-08-2025"
2026-12-02T11:19:13.1817517Z             "DisasterRecovery"     = "false"
2026-12-02T11:19:13.1817795Z             "Environment"          = "Acceptance"
2026-12-02T11:19:13.1818061Z             "IaaSUpdateSchedule"   = "1month3wednesday"
2026-12-02T11:19:13.1818347Z             "OperationsCommitment" = "MCP_RUN"
2026-12-02T11:19:13.1818628Z             "OperationsContact"    = "team.thechallengers@tennet.eu"
2026-12-02T11:19:13.1818911Z             "OrgCode"              = "Ten"
2026-12-02T11:19:13.1819168Z             "Owner"                = "emma.van.der.veen@tennet.eu"
2026-12-02T11:19:13.1819554Z           [31m-[0m[0m "OwnerEmail"           = "emma.van.der.veen@tennet.eu" [90m-> null[0m[0m
2026-12-02T11:19:13.1819853Z             "RegionName"           = "Netherlands"
2026-12-02T11:19:13.1820119Z             "ServiceClass"         = "Bronze"
2026-12-02T11:19:13.1820377Z             "ServiceType"          = "CPS.MSA.24004.001"
2026-12-02T11:19:13.1820658Z             "SolutionGroup"        = "CAP MCP"
2026-12-02T11:19:13.1820914Z             "UnitCode"             = "CPS.MSA.24003.001"
2026-12-02T11:19:13.1821275Z             "Workload"             = "MyTenneT-acc1"
2026-12-02T11:19:13.1821543Z             "module"               = "azure-kubernetes-service"
2026-12-02T11:19:13.1821796Z         }
2026-12-02T11:19:13.1822090Z         [90m# (16 unchanged attributes hidden)[0m[0m
2026-12-02T11:19:13.1822348Z     }
2026-12-02T11:19:13.1822446Z 
2026-12-02T11:19:13.1822796Z [1m  # module.aks.azurerm_monitor_diagnostic_setting.aks[0m will be updated in-place
2026-12-02T11:19:13.1823210Z [0m  [33m~[0m[0m resource "azurerm_monitor_diagnostic_setting" "aks" {
2026-12-02T11:19:13.1823727Z         id                             = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.ContainerService/managedClusters/aks-nl-myte1-acc-euw-aks-001|aks-logging"
2026-12-02T11:19:13.1824124Z         name                           = "aks-logging"
2026-12-02T11:19:13.1824445Z         [90m# (5 unchanged attributes hidden)[0m[0m
2026-12-02T11:19:13.1824659Z 
2026-12-02T11:19:13.1824949Z       [31m-[0m[0m enabled_log {
2026-12-02T11:19:13.1825289Z           [31m-[0m[0m category       = "kube-apiserver" [90m-> null[0m[0m
2026-12-02T11:19:13.1825645Z             [90m# (1 unchanged attribute hidden)[0m[0m
2026-12-02T11:19:13.1825762Z 
2026-12-02T11:19:13.1826050Z           [31m-[0m[0m retention_policy {
2026-12-02T11:19:13.1826360Z               [31m-[0m[0m days    = 0 [90m-> null[0m[0m
2026-12-02T11:19:13.1826700Z               [31m-[0m[0m enabled = false [90m-> null[0m[0m
2026-12-02T11:19:13.1826945Z             }
2026-12-02T11:19:13.1827170Z         }
2026-12-02T11:19:13.1827423Z       [31m-[0m[0m enabled_log {
2026-12-02T11:19:13.1827761Z           [31m-[0m[0m category       = "kube-audit" [90m-> null[0m[0m
2026-12-02T11:19:13.1828089Z             [90m# (1 unchanged attribute hidden)[0m[0m
2026-12-02T11:19:13.1828219Z 
2026-12-02T11:19:13.1828484Z           [31m-[0m[0m retention_policy {
2026-12-02T11:19:13.1828806Z               [31m-[0m[0m days    = 0 [90m-> null[0m[0m
2026-12-02T11:19:13.1829129Z               [31m-[0m[0m enabled = false [90m-> null[0m[0m
2026-12-02T11:19:13.1829383Z             }
2026-12-02T11:19:13.1829584Z         }
2026-12-02T11:19:13.1829850Z       [31m-[0m[0m enabled_log {
2026-12-02T11:19:13.1830177Z           [31m-[0m[0m category       = "kube-audit-admin" [90m-> null[0m[0m
2026-12-02T11:19:13.1830526Z             [90m# (1 unchanged attribute hidden)[0m[0m
2026-12-02T11:19:13.1830641Z 
2026-12-02T11:19:13.1830921Z           [31m-[0m[0m retention_policy {
2026-12-02T11:19:13.1831317Z               [31m-[0m[0m days    = 0 [90m-> null[0m[0m
2026-12-02T11:19:13.1831649Z               [31m-[0m[0m enabled = false [90m-> null[0m[0m
2026-12-02T11:19:13.1831893Z             }
2026-12-02T11:19:13.1832100Z         }
2026-12-02T11:19:13.1832351Z       [32m+[0m[0m enabled_log {
2026-12-02T11:19:13.1832670Z           [32m+[0m[0m category_group = "allLogs"
2026-12-02T11:19:13.1832996Z             [90m# (1 unchanged attribute hidden)[0m[0m
2026-12-02T11:19:13.1833247Z         }
2026-12-02T11:19:13.1833498Z       [32m+[0m[0m enabled_log {
2026-12-02T11:19:13.1833807Z           [32m+[0m[0m category_group = "audit"
2026-12-02T11:19:13.1834118Z             [90m# (1 unchanged attribute hidden)[0m[0m
2026-12-02T11:19:13.1834370Z         }
2026-12-02T11:19:13.1834447Z 
2026-12-02T11:19:13.1834832Z         [90m# (2 unchanged blocks hidden)[0m[0m
2026-12-02T11:19:13.1835066Z     }
2026-12-02T11:19:13.1835159Z 
2026-12-02T11:19:13.1835508Z [1m  # module.aks.azurerm_private_endpoint.kv_private_endpoint[0][0m will be updated in-place
2026-12-02T11:19:13.1835938Z [0m  [33m~[0m[0m resource "azurerm_private_endpoint" "kv_private_endpoint" {
2026-12-02T11:19:13.1836427Z         id                            = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/privateEndpoints/pep-vault-nl-myte1-acc-euw-aks-001"
2026-12-02T11:19:13.1836910Z         name                          = "pep-vault-nl-myte1-acc-euw-aks-001"
2026-12-02T11:19:13.1837236Z       [33m~[0m[0m tags                          = {
2026-12-02T11:19:13.1837494Z             "ApplicationName"      = "MyTenneT"
2026-12-02T11:19:13.1837784Z             "ApproverContact"      = "coos.walinga@tennet.eu"
2026-12-02T11:19:13.1838179Z           [33m~[0m[0m "BusinessContact"      = "carry.block@tennet.eu " [33m->[0m[0m "carry.block@tennet.eu"
2026-12-02T11:19:13.1838598Z           [33m~[0m[0m "BusinessLevel"        = "non-critical" [33m->[0m[0m "Non-critical"
2026-12-02T11:19:13.1838910Z             "BusinessUnit"         = "BTO-SM-CA"
2026-12-02T11:19:13.1839160Z             "CMDB-ID"              = "BA00098"
2026-12-02T11:19:13.1839429Z             "CostCentre"           = "I-1000110-13-07-01"
2026-12-02T11:19:13.1839688Z             "CreatedBy"            = "terraform"
2026-12-02T11:19:13.1840011Z             "DataClassification"   = "C3 I3 A3"
2026-12-02T11:19:13.1840272Z             "DateCreated"          = "01-08-2025"
2026-12-02T11:19:13.1840540Z             "DisasterRecovery"     = "false"
2026-12-02T11:19:13.1840793Z             "Environment"          = "Acceptance"
2026-12-02T11:19:13.1841075Z             "IaaSUpdateSchedule"   = "1month3wednesday"
2026-12-02T11:19:13.1841352Z             "OperationsCommitment" = "MCP_RUN"
2026-12-02T11:19:13.1841649Z             "OperationsContact"    = "team.thechallengers@tennet.eu"
2026-12-02T11:19:13.1841922Z             "OrgCode"              = "Ten"
2026-12-02T11:19:13.1842193Z             "Owner"                = "emma.van.der.veen@tennet.eu"
2026-12-02T11:19:13.1842563Z           [31m-[0m[0m "OwnerEmail"           = "emma.van.der.veen@tennet.eu" [90m-> null[0m[0m
2026-12-02T11:19:13.1842873Z             "RegionName"           = "Netherlands"
2026-12-02T11:19:13.1843126Z             "ServiceClass"         = "Bronze"
2026-12-02T11:19:13.1843400Z             "ServiceType"          = "CPS.MSA.24004.001"
2026-12-02T11:19:13.1843664Z             "SolutionGroup"        = "CAP MCP"
2026-12-02T11:19:13.1843935Z             "UnitCode"             = "CPS.MSA.24003.001"
2026-12-02T11:19:13.1844196Z             "Workload"             = "MyTenneT-acc1"
2026-12-02T11:19:13.1844478Z             "module"               = "azure-kubernetes-service"
2026-12-02T11:19:13.1844793Z         }
2026-12-02T11:19:13.1845095Z         [90m# (8 unchanged attributes hidden)[0m[0m
2026-12-02T11:19:13.1845223Z 
2026-12-02T11:19:13.1845499Z         [90m# (2 unchanged blocks hidden)[0m[0m
2026-12-02T11:19:13.1845738Z     }
2026-12-02T11:19:13.1845922Z 
2026-12-02T11:19:13.1846254Z [1m  # module.aks.azurerm_public_ip.appgw_pip[0m will be updated in-place
2026-12-02T11:19:13.1846633Z [0m  [33m~[0m[0m resource "azurerm_public_ip" "appgw_pip" {
2026-12-02T11:19:13.1847099Z         id                      = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/publicIPAddresses/pip-appgw-nl-myte1-acc-euw-aks-001"
2026-12-02T11:19:13.1847496Z         name                    = "pip-appgw-nl-myte1-acc-euw-aks-001"
2026-12-02T11:19:13.1847816Z       [33m~[0m[0m tags                    = {
2026-12-02T11:19:13.1848066Z             "ApplicationName"      = "MyTenneT"
2026-12-02T11:19:13.1848355Z             "ApproverContact"      = "coos.walinga@tennet.eu"
2026-12-02T11:19:13.1848743Z           [33m~[0m[0m "BusinessContact"      = "carry.block@tennet.eu " [33m->[0m[0m "carry.block@tennet.eu"
2026-12-02T11:19:13.1849166Z           [33m~[0m[0m "BusinessLevel"        = "non-critical" [33m->[0m[0m "Non-critical"
2026-12-02T11:19:13.1849480Z             "BusinessUnit"         = "BTO-SM-CA"
2026-12-02T11:19:13.1849730Z             "CMDB-ID"              = "BA00098"
2026-12-02T11:19:13.1850003Z             "CostCentre"           = "I-1000110-13-07-01"
2026-12-02T11:19:13.1850263Z             "CreatedBy"            = "terraform"
2026-12-02T11:19:13.1850532Z             "DataClassification"   = "C3 I3 A3"
2026-12-02T11:19:13.1850898Z             "DateCreated"          = "01-08-2025"
2026-12-02T11:19:13.1851174Z             "DisasterRecovery"     = "false"
2026-12-02T11:19:13.1851434Z             "Environment"          = "Acceptance"
2026-12-02T11:19:13.1851717Z             "IaaSUpdateSchedule"   = "1month3wednesday"
2026-12-02T11:19:13.1851993Z             "OperationsCommitment" = "MCP_RUN"
2026-12-02T11:19:13.1852303Z             "OperationsContact"    = "team.thechallengers@tennet.eu"
2026-12-02T11:19:13.1852574Z             "OrgCode"              = "Ten"
2026-12-02T11:19:13.1852845Z             "Owner"                = "emma.van.der.veen@tennet.eu"
2026-12-02T11:19:13.1853216Z           [31m-[0m[0m "OwnerEmail"           = "emma.van.der.veen@tennet.eu" [90m-> null[0m[0m
2026-12-02T11:19:13.1853529Z             "RegionName"           = "Netherlands"
2026-12-02T11:19:13.1853780Z             "ServiceClass"         = "Bronze"
2026-12-02T11:19:13.1854054Z             "ServiceType"          = "CPS.MSA.24004.001"
2026-12-02T11:19:13.1854316Z             "SolutionGroup"        = "CAP MCP"
2026-12-02T11:19:13.1854676Z             "UnitCode"             = "CPS.MSA.24003.001"
2026-12-02T11:19:13.1854938Z             "Workload"             = "MyTenneT-acc1"
2026-12-02T11:19:13.1855226Z             "module"               = "azure-kubernetes-service"
2026-12-02T11:19:13.1855512Z         }
2026-12-02T11:19:13.1855817Z         [90m# (16 unchanged attributes hidden)[0m[0m
2026-12-02T11:19:13.1856060Z     }
2026-12-02T11:19:13.1856155Z 
2026-12-02T11:19:13.1856498Z [1m  # module.aks.azurerm_resource_group.aks_resources[0][0m will be updated in-place
2026-12-02T11:19:13.1856968Z [0m  [33m~[0m[0m resource "azurerm_resource_group" "aks_resources" {
2026-12-02T11:19:13.1857384Z         id         = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001"
2026-12-02T11:19:13.1857689Z         name       = "rg-nl-myte1-acc-euw-aks-001"
2026-12-02T11:19:13.1857991Z       [33m~[0m[0m tags       = {
2026-12-02T11:19:13.1858245Z             "ApplicationName"      = "MyTenneT"
2026-12-02T11:19:13.1858530Z             "ApproverContact"      = "coos.walinga@tennet.eu"
2026-12-02T11:19:13.1858813Z             "BusinessContact"      = "carry.block@tennet.eu"
2026-12-02T11:19:13.1859198Z           [33m~[0m[0m "BusinessLevel"        = "non-critical" [33m->[0m[0m "Non-critical"
2026-12-02T11:19:13.1859491Z             "BusinessUnit"         = "BTO-SM-CA"
2026-12-02T11:19:13.1859762Z             "CMDB-ID"              = "BA00098"
2026-12-02T11:19:13.1860021Z             "CostCentre"           = "I-1000110-13-07-01"
2026-12-02T11:19:13.1860380Z             "CreatedBy"            = "terraform"
2026-12-02T11:19:13.1860634Z             "DataClassification"   = "C3 I3 A3"
2026-12-02T11:19:13.1860908Z             "DateCreated"          = "01-08-2025"
2026-12-02T11:19:13.1861161Z             "DisasterRecovery"     = "false"
2026-12-02T11:19:13.1861429Z             "Environment"          = "Acceptance"
2026-12-02T11:19:13.1861691Z             "IaaSUpdateSchedule"   = "1month3wednesday"
2026-12-02T11:19:13.1861988Z             "OperationsCommitment" = "MCP_RUN"
2026-12-02T11:19:13.1862268Z             "OperationsContact"    = "team.thechallengers@tennet.eu"
2026-12-02T11:19:13.1862555Z             "OrgCode"              = "Ten"
2026-12-02T11:19:13.1862827Z             "Owner"                = "emma.van.der.veen@tennet.eu"
2026-12-02T11:19:13.1863196Z           [31m-[0m[0m "OwnerEmail"           = "emma.van.der.veen@tennet.eu" [90m-> null[0m[0m
2026-12-02T11:19:13.1863507Z             "RegionName"           = "Netherlands"
2026-12-02T11:19:13.1863763Z             "ServiceClass"         = "Bronze"
2026-12-02T11:19:13.1864141Z             "ServiceType"          = "CPS.MSA.24004.001"
2026-12-02T11:19:13.1864404Z             "SolutionGroup"        = "CAP MCP"
2026-12-02T11:19:13.1864743Z             "UnitCode"             = "CPS.MSA.24003.001"
2026-12-02T11:19:13.1865002Z             "Workload"             = "MyTenneT-acc1"
2026-12-02T11:19:13.1865367Z             "module"               = "azure-kubernetes-service"
2026-12-02T11:19:13.1865608Z         }
2026-12-02T11:19:13.1865915Z         [90m# (2 unchanged attributes hidden)[0m[0m
2026-12-02T11:19:13.1866160Z     }
2026-12-02T11:19:13.1866256Z 
2026-12-02T11:19:13.1866613Z [1m  # module.aks.azurerm_role_assignment.aks_ingress_uaid_permissions_on_vnet[0m will be created
2026-12-02T11:19:13.1867062Z [0m  [32m+[0m[0m resource "azurerm_role_assignment" "aks_ingress_uaid_permissions_on_vnet" {
2026-12-02T11:19:13.1867445Z       [32m+[0m[0m condition_version                = (known after apply)
2026-12-02T11:19:13.1867799Z       [32m+[0m[0m id                               = (known after apply)
2026-12-02T11:19:13.1868120Z       [32m+[0m[0m name                             = (known after apply)
2026-12-02T11:19:13.1868467Z       [32m+[0m[0m principal_id                     = (known after apply)
2026-12-02T11:19:13.1868803Z       [32m+[0m[0m principal_type                   = (known after apply)
2026-12-02T11:19:13.1869170Z       [32m+[0m[0m role_definition_id               = (known after apply)
2026-12-02T11:19:13.1869529Z       [32m+[0m[0m role_definition_name             = "Contributor"
2026-12-02T11:19:13.1870130Z       [32m+[0m[0m scope                            = "/subscriptions/***/resourceGroups/rg-nl-cf-myte1-acc-euw-yjjlh-001/providers/Microsoft.Network/virtualNetworks/vnet-nl-cf-myte1-acc-euw-yjjlh-001"
2026-12-02T11:19:13.1870625Z       [32m+[0m[0m skip_service_principal_aad_check = (known after apply)
2026-12-02T11:19:13.1870900Z     }
2026-12-02T11:19:13.1870981Z 
2026-12-02T11:19:13.1871373Z [1m  # module.aks.azurerm_role_assignment.aks_ingress_uaid_reader_on_apgw_resource_group[0m will be created
2026-12-02T11:19:13.1871829Z [0m  [32m+[0m[0m resource "azurerm_role_assignment" "aks_ingress_uaid_reader_on_apgw_resource_group" {
2026-12-02T11:19:13.1872230Z       [32m+[0m[0m condition_version                = (known after apply)
2026-12-02T11:19:13.1872563Z       [32m+[0m[0m id                               = (known after apply)
2026-12-02T11:19:13.1872899Z       [32m+[0m[0m name                             = (known after apply)
2026-12-02T11:19:13.1873224Z       [32m+[0m[0m principal_id                     = (known after apply)
2026-12-02T11:19:13.1873575Z       [32m+[0m[0m principal_type                   = (known after apply)
2026-12-02T11:19:13.1873912Z       [32m+[0m[0m role_definition_id               = (known after apply)
2026-12-02T11:19:13.1874267Z       [32m+[0m[0m role_definition_name             = "Contributor"
2026-12-02T11:19:13.1880953Z       [32m+[0m[0m scope                            = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001"
2026-12-02T11:19:13.1881374Z       [32m+[0m[0m skip_service_principal_aad_check = (known after apply)
2026-12-02T11:19:13.1881657Z     }
2026-12-02T11:19:13.1881736Z 
2026-12-02T11:19:13.1882125Z [1m  # module.aks.azurerm_user_assigned_identity.aks_user_assigned_identity[0m will be updated in-place
2026-12-02T11:19:13.1882570Z [0m  [33m~[0m[0m resource "azurerm_user_assigned_identity" "aks_user_assigned_identity" {
2026-12-02T11:19:13.1883070Z         id                  = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.ManagedIdentity/userAssignedIdentities/id-nl-myte1-acc-euw-aks-001"
2026-12-02T11:19:13.1883482Z         name                = "id-nl-myte1-acc-euw-aks-001"
2026-12-02T11:19:13.1883775Z       [33m~[0m[0m tags                = {
2026-12-02T11:19:13.1884045Z             "ApplicationName"      = "MyTenneT"
2026-12-02T11:19:13.1884322Z             "ApproverContact"      = "coos.walinga@tennet.eu"
2026-12-02T11:19:13.1884734Z             "BusinessContact"      = "carry.block@tennet.eu"
2026-12-02T11:19:13.1885103Z           [33m~[0m[0m "BusinessLevel"        = "non-critical" [33m->[0m[0m "Non-critical"
2026-12-02T11:19:13.1885419Z             "BusinessUnit"         = "BTO-SM-CA"
2026-12-02T11:19:13.1885669Z             "CMDB-ID"              = "BA00098"
2026-12-02T11:19:13.1886089Z             "CostCentre"           = "I-1000110-13-07-01"
2026-12-02T11:19:13.1886349Z             "CreatedBy"            = "terraform"
2026-12-02T11:19:13.1886620Z             "DataClassification"   = "C3 I3 A3"
2026-12-02T11:19:13.1886880Z             "DateCreated"          = "01-08-2025"
2026-12-02T11:19:13.1887152Z             "DisasterRecovery"     = "false"
2026-12-02T11:19:13.1887404Z             "Environment"          = "Acceptance"
2026-12-02T11:19:13.1887684Z             "IaaSUpdateSchedule"   = "1month3wednesday"
2026-12-02T11:19:13.1887959Z             "OperationsCommitment" = "MCP_RUN"
2026-12-02T11:19:13.1888259Z             "OperationsContact"    = "team.thechallengers@tennet.eu"
2026-12-02T11:19:13.1888542Z             "OrgCode"              = "Ten"
2026-12-02T11:19:13.1888798Z             "Owner"                = "emma.van.der.veen@tennet.eu"
2026-12-02T11:19:13.1889177Z           [31m-[0m[0m "OwnerEmail"           = "emma.van.der.veen@tennet.eu" [90m-> null[0m[0m
2026-12-02T11:19:13.1889480Z             "RegionName"           = "Netherlands"
2026-12-02T11:19:13.1889745Z             "ServiceClass"         = "Bronze"
2026-12-02T11:19:13.1890004Z             "ServiceType"          = "CPS.MSA.24004.001"
2026-12-02T11:19:13.1890280Z             "SolutionGroup"        = "CAP MCP"
2026-12-02T11:19:13.1890537Z             "UnitCode"             = "CPS.MSA.24003.001"
2026-12-02T11:19:13.1890815Z             "Workload"             = "MyTenneT-acc1"
2026-12-02T11:19:13.1891082Z             "module"               = "azure-kubernetes-service"
2026-12-02T11:19:13.1891339Z         }
2026-12-02T11:19:13.1891626Z         [90m# (6 unchanged attributes hidden)[0m[0m
2026-12-02T11:19:13.1891885Z     }
2026-12-02T11:19:13.1891965Z 
2026-12-02T11:19:13.1892345Z [1m  # module.aks.azurerm_user_assigned_identity.appgw_user_assigned_identity[0m will be updated in-place
2026-12-02T11:19:13.1892791Z [0m  [33m~[0m[0m resource "azurerm_user_assigned_identity" "appgw_user_assigned_identity" {
2026-12-02T11:19:13.1893299Z         id                  = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.ManagedIdentity/userAssignedIdentities/id-appgw-nl-myte1-acc-euw-aks-001"
2026-12-02T11:19:13.1893711Z         name                = "id-appgw-nl-myte1-acc-euw-aks-001"
2026-12-02T11:19:13.1894008Z       [33m~[0m[0m tags                = {
2026-12-02T11:19:13.1894278Z             "ApplicationName"      = "MyTenneT"
2026-12-02T11:19:13.1894632Z             "ApproverContact"      = "coos.walinga@tennet.eu"
2026-12-02T11:19:13.1895028Z             "BusinessContact"      = "carry.block@tennet.eu"
2026-12-02T11:19:13.1895398Z           [33m~[0m[0m "BusinessLevel"        = "non-critical" [33m->[0m[0m "Non-critical"
2026-12-02T11:19:13.1895702Z             "BusinessUnit"         = "BTO-SM-CA"
2026-12-02T11:19:13.1895951Z             "CMDB-ID"              = "BA00098"
2026-12-02T11:19:13.1896223Z             "CostCentre"           = "I-1000110-13-07-01"
2026-12-02T11:19:13.1896489Z             "CreatedBy"            = "terraform"
2026-12-02T11:19:13.1896760Z             "DataClassification"   = "C3 I3 A3"
2026-12-02T11:19:13.1897022Z             "DateCreated"          = "01-08-2025"
2026-12-02T11:19:13.1897289Z             "DisasterRecovery"     = "false"
2026-12-02T11:19:13.1897543Z             "Environment"          = "Acceptance"
2026-12-02T11:19:13.1897821Z             "IaaSUpdateSchedule"   = "1month3wednesday"
2026-12-02T11:19:13.1898095Z             "OperationsCommitment" = "MCP_RUN"
2026-12-02T11:19:13.1898398Z             "OperationsContact"    = "team.thechallengers@tennet.eu"
2026-12-02T11:19:13.1898663Z             "OrgCode"              = "Ten"
2026-12-02T11:19:13.1898933Z             "Owner"                = "emma.van.der.veen@tennet.eu"
2026-12-02T11:19:13.1899316Z           [31m-[0m[0m "OwnerEmail"           = "emma.van.der.veen@tennet.eu" [90m-> null[0m[0m
2026-12-02T11:19:13.1899612Z             "RegionName"           = "Netherlands"
2026-12-02T11:19:13.1899950Z             "ServiceClass"         = "Bronze"
2026-12-02T11:19:13.1900207Z             "ServiceType"          = "CPS.MSA.24004.001"
2026-12-02T11:19:13.1900485Z             "SolutionGroup"        = "CAP MCP"
2026-12-02T11:19:13.1900742Z             "UnitCode"             = "CPS.MSA.24003.001"
2026-12-02T11:19:13.1901016Z             "Workload"             = "MyTenneT-acc1"
2026-12-02T11:19:13.1901282Z             "module"               = "azure-kubernetes-service"
2026-12-02T11:19:13.1901533Z         }
2026-12-02T11:19:13.1901818Z         [90m# (6 unchanged attributes hidden)[0m[0m
2026-12-02T11:19:13.1902075Z     }
2026-12-02T11:19:13.1902154Z 
2026-12-02T11:19:13.1902540Z [1m  # module.aks.azurerm_web_application_firewall_policy.wafpolicy-default-aks[0m will be updated in-place
2026-12-02T11:19:13.1902986Z [0m  [33m~[0m[0m resource "azurerm_web_application_firewall_policy" "wafpolicy-default-aks" {
2026-12-02T11:19:13.1903531Z         id                  = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/applicationGatewayWebApplicationFirewallPolicies/waf-default-appgw-nl-myte1-acc-euw-aks-001"
2026-12-02T11:19:13.1903984Z         name                = "waf-default-appgw-nl-myte1-acc-euw-aks-001"
2026-12-02T11:19:13.1904294Z       [33m~[0m[0m tags                = {
2026-12-02T11:19:13.1904638Z             "ApplicationName"      = "MyTenneT"
2026-12-02T11:19:13.1904912Z             "ApproverContact"      = "coos.walinga@tennet.eu"
2026-12-02T11:19:13.1905210Z             "BusinessContact"      = "carry.block@tennet.eu"
2026-12-02T11:19:13.1905652Z           [33m~[0m[0m "BusinessLevel"        = "non-critical" [33m->[0m[0m "Non-critical"
2026-12-02T11:19:13.1905962Z             "BusinessUnit"         = "BTO-SM-CA"
2026-12-02T11:19:13.1906214Z             "CMDB-ID"              = "BA00098"
2026-12-02T11:19:13.1906488Z             "CostCentre"           = "I-1000110-13-07-01"
2026-12-02T11:19:13.1906751Z             "CreatedBy"            = "terraform"
2026-12-02T11:19:13.1907023Z             "DataClassification"   = "C3 I3 A3"
2026-12-02T11:19:13.1907282Z             "DateCreated"          = "01-08-2025"
2026-12-02T11:19:13.1907550Z             "DisasterRecovery"     = "false"
2026-12-02T11:19:13.1907805Z             "Environment"          = "Acceptance"
2026-12-02T11:19:13.1908090Z             "IaaSUpdateSchedule"   = "1month3wednesday"
2026-12-02T11:19:13.1908362Z             "OperationsCommitment" = "MCP_RUN"
2026-12-02T11:19:13.1908660Z             "OperationsContact"    = "team.thechallengers@tennet.eu"
2026-12-02T11:19:13.1909040Z             "OrgCode"              = "Ten"
2026-12-02T11:19:13.1909301Z             "Owner"                = "emma.van.der.veen@tennet.eu"
2026-12-02T11:19:13.1909696Z           [31m-[0m[0m "OwnerEmail"           = "emma.van.der.veen@tennet.eu" [90m-> null[0m[0m
2026-12-02T11:19:13.1909992Z             "RegionName"           = "Netherlands"
2026-12-02T11:19:13.1910266Z             "ServiceClass"         = "Bronze"
2026-12-02T11:19:13.1910522Z             "ServiceType"          = "CPS.MSA.24004.001"
2026-12-02T11:19:13.1910798Z             "SolutionGroup"        = "CAP MCP"
2026-12-02T11:19:13.1911055Z             "UnitCode"             = "CPS.MSA.24003.001"
2026-12-02T11:19:13.1911328Z             "Workload"             = "MyTenneT-acc1"
2026-12-02T11:19:13.1911598Z             "module"               = "azure-kubernetes-service"
2026-12-02T11:19:13.1911850Z         }
2026-12-02T11:19:13.1912131Z         [90m# (4 unchanged attributes hidden)[0m[0m
2026-12-02T11:19:13.1912266Z 
2026-12-02T11:19:13.1912544Z         [90m# (2 unchanged blocks hidden)[0m[0m
2026-12-02T11:19:13.1912798Z     }
2026-12-02T11:19:13.1912876Z 
2026-12-02T11:19:13.1913248Z [1m  # module.aks.module.backup[0].data.azurerm_client_config.current[0m will be read during apply
2026-12-02T11:19:13.1913589Z   # (depends on a resource or a module with changes pending)
2026-12-02T11:19:13.1914017Z [0m [36m<=[0m[0m data "azurerm_client_config" "current" {
2026-12-02T11:19:13.1914343Z       [32m+[0m[0m client_id       = (known after apply)
2026-12-02T11:19:13.1914759Z       [32m+[0m[0m id              = (known after apply)
2026-12-02T11:19:13.1915077Z       [32m+[0m[0m object_id       = (known after apply)
2026-12-02T11:19:13.1915416Z       [32m+[0m[0m subscription_id = (known after apply)
2026-12-02T11:19:13.1915739Z       [32m+[0m[0m tenant_id       = (known after apply)
2026-12-02T11:19:13.1915998Z     }
2026-12-02T11:19:13.1916091Z 
2026-12-02T11:19:13.1916478Z [1m  # module.aks.module.backup[0].azurerm_data_protection_backup_vault.bkp_backup_vault[0m will be updated in-place
2026-12-02T11:19:13.1916941Z [0m  [33m~[0m[0m resource "azurerm_data_protection_backup_vault" "bkp_backup_vault" {
2026-12-02T11:19:13.1917421Z         id                           = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.DataProtection/backupVaults/bvault-nl-myte1-acc-euw-aks-001"
2026-12-02T11:19:13.1917825Z         name                         = "bvault-nl-myte1-acc-euw-aks-001"
2026-12-02T11:19:13.1918148Z       [33m~[0m[0m tags                         = {
2026-12-02T11:19:13.1918402Z             "ApplicationName"      = "MyTenneT"
2026-12-02T11:19:13.1918711Z             "ApproverContact"      = "coos.walinga@tennet.eu"
2026-12-02T11:19:13.1918998Z             "BusinessContact"      = "carry.block@tennet.eu"
2026-12-02T11:19:13.1919380Z           [33m~[0m[0m "BusinessLevel"        = "non-critical" [33m->[0m[0m "Non-critical"
2026-12-02T11:19:13.1919680Z             "BusinessUnit"         = "BTO-SM-CA"
2026-12-02T11:19:13.1919948Z             "CMDB-ID"              = "BA00098"
2026-12-02T11:19:13.1920206Z             "CostCentre"           = "I-1000110-13-07-01"
2026-12-02T11:19:13.1920484Z             "CreatedBy"            = "terraform"
2026-12-02T11:19:13.1920741Z             "DataClassification"   = "C3 I3 A3"
2026-12-02T11:19:13.1921015Z             "DateCreated"          = "01-08-2025"
2026-12-02T11:19:13.1921271Z             "DisasterRecovery"     = "false"
2026-12-02T11:19:13.1921546Z             "Environment"          = "Acceptance"
2026-12-02T11:19:13.1921812Z             "IaaSUpdateSchedule"   = "1month3wednesday"
2026-12-02T11:19:13.1922185Z           [33m~[0m[0m "OperationsCommitment" = "MCP_STACK" [33m->[0m[0m "MCP_RUN"
2026-12-02T11:19:13.1922510Z             "OperationsContact"    = "team.thechallengers@tennet.eu"
2026-12-02T11:19:13.1922861Z           [33m~[0m[0m "OrgCode"              = "ten" [33m->[0m[0m "Ten"
2026-12-02T11:19:13.1923243Z             "Owner"                = "emma.van.der.veen@tennet.eu"
2026-12-02T11:19:13.1923617Z           [31m-[0m[0m "OwnerEmail"           = "emma.van.der.veen@tennet.eu" [90m-> null[0m[0m
2026-12-02T11:19:13.1923931Z             "RegionName"           = "Netherlands"
2026-12-02T11:19:13.1924187Z             "ServiceClass"         = "Bronze"
2026-12-02T11:19:13.1924462Z             "ServiceType"          = "CPS.MSA.24004.001"
2026-12-02T11:19:13.1925029Z             "SolutionGroup"        = "CAP MCP"
2026-12-02T11:19:13.1925311Z             "UnitCode"             = "CPS.MSA.24003.001"
2026-12-02T11:19:13.1925569Z             "Workload"             = "MyTenneT-acc1"
2026-12-02T11:19:13.1925851Z             "module"               = "azure-kubernetes-service"
2026-12-02T11:19:13.1926090Z         }
2026-12-02T11:19:13.1926398Z         [90m# (8 unchanged attributes hidden)[0m[0m
2026-12-02T11:19:13.1926511Z 
2026-12-02T11:19:13.1926805Z         [90m# (1 unchanged block hidden)[0m[0m
2026-12-02T11:19:13.1927041Z     }
2026-12-02T11:19:13.1927134Z 
2026-12-02T11:19:13.1927518Z [1m  # module.aks.module.backup[0].azurerm_kubernetes_cluster_extension.bkp_extension[0m will be updated in-place
2026-12-02T11:19:13.1927973Z [0m  [33m~[0m[0m resource "azurerm_kubernetes_cluster_extension" "bkp_extension" {
2026-12-02T11:19:13.1928324Z       [33m~[0m[0m configuration_settings           = {
2026-12-02T11:19:13.1928809Z           [31m-[0m[0m "configuration.backupStorageLocation.bucket"                   = "backup-container"
2026-12-02T11:19:13.1929273Z           [31m-[0m[0m "configuration.backupStorageLocation.config.resourceGroup"     = "rg-nl-myte1-acc-euw-aks-001"
2026-12-02T11:19:13.1929734Z           [31m-[0m[0m "configuration.backupStorageLocation.config.storageAccount"    = "stnlmyte1accuwaks001"
2026-12-02T11:19:13.1930251Z           [31m-[0m[0m "configuration.backupStorageLocation.config.storageAccountURI" = "https://stnlmyte1accuwaks001.blob.core.windows.net/"
2026-12-02T11:19:13.1930790Z           [31m-[0m[0m "configuration.backupStorageLocation.config.subscriptionId"    = "***"
2026-12-02T11:19:13.1931217Z           [31m-[0m[0m "configuration.backupStorageLocation.config.useAAD"            = "true"
2026-12-02T11:19:13.1931670Z           [31m-[0m[0m "credentials.subscriptionId"                                   = "***"
2026-12-02T11:19:13.1932097Z           [31m-[0m[0m "credentials.tenantId"                                         = "***"
2026-12-02T11:19:13.1932368Z         } -> (known after apply)
2026-12-02T11:19:13.1932879Z         id                               = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.ContainerService/managedClusters/aks-nl-myte1-acc-euw-aks-001/providers/Microsoft.KubernetesConfiguration/extensions/bkp-extension-nl-myte1-acc-euw-aks"
2026-12-02T11:19:13.1933377Z         name                             = "bkp-extension-nl-myte1-acc-euw-aks"
2026-12-02T11:19:13.1933708Z         [90m# (9 unchanged attributes hidden)[0m[0m
2026-12-02T11:19:13.1933970Z     }
2026-12-02T11:19:13.1934049Z 
2026-12-02T11:19:13.1934428Z [1m  # module.aks.module.backup[0].azurerm_monitor_action_group.bkp_ag_alerts[0m will be updated in-place
2026-12-02T11:19:13.1934931Z [0m  [33m~[0m[0m resource "azurerm_monitor_action_group" "bkp_ag_alerts" {
2026-12-02T11:19:13.1935390Z         id                  = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Insights/actionGroups/ag-bkp-nl-myte1-acc-euw-aks"
2026-12-02T11:19:13.1935778Z         name                = "ag-bkp-nl-myte1-acc-euw-aks"
2026-12-02T11:19:13.1936074Z       [33m~[0m[0m tags                = {
2026-12-02T11:19:13.1936347Z             "ApplicationName"      = "MyTenneT"
2026-12-02T11:19:13.1936618Z             "ApproverContact"      = "coos.walinga@tennet.eu"
2026-12-02T11:19:13.1936915Z             "BusinessContact"      = "carry.block@tennet.eu"
2026-12-02T11:19:13.1937275Z           [33m~[0m[0m "BusinessLevel"        = "non-critical" [33m->[0m[0m "Non-critical"
2026-12-02T11:19:13.1937660Z             "BusinessUnit"         = "BTO-SM-CA"
2026-12-02T11:19:13.1937910Z             "CMDB-ID"              = "BA00098"
2026-12-02T11:19:13.1938180Z             "CostCentre"           = "I-1000110-13-07-01"
2026-12-02T11:19:13.1938441Z             "CreatedBy"            = "terraform"
2026-12-02T11:19:13.1938714Z             "DataClassification"   = "C3 I3 A3"
2026-12-02T11:19:13.1938968Z             "DateCreated"          = "01-08-2025"
2026-12-02T11:19:13.1939237Z             "DisasterRecovery"     = "false"
2026-12-02T11:19:13.1939493Z             "Environment"          = "Acceptance"
2026-12-02T11:19:13.1939825Z             "IaaSUpdateSchedule"   = "1month3wednesday"
2026-12-02T11:19:13.1940192Z           [33m~[0m[0m "OperationsCommitment" = "MCP_STACK" [33m->[0m[0m "MCP_RUN"
2026-12-02T11:19:13.1940522Z             "OperationsContact"    = "team.thechallengers@tennet.eu"
2026-12-02T11:19:13.1940868Z           [33m~[0m[0m "OrgCode"              = "ten" [33m->[0m[0m "Ten"
2026-12-02T11:19:13.1941173Z             "Owner"                = "emma.van.der.veen@tennet.eu"
2026-12-02T11:19:13.1941558Z           [31m-[0m[0m "OwnerEmail"           = "emma.van.der.veen@tennet.eu" [90m-> null[0m[0m
2026-12-02T11:19:13.1941850Z             "RegionName"           = "Netherlands"
2026-12-02T11:19:13.1942119Z             "ServiceClass"         = "Bronze"
2026-12-02T11:19:13.1942459Z             "ServiceType"          = "CPS.MSA.24004.001"
2026-12-02T11:19:13.1942734Z             "SolutionGroup"        = "CAP MCP"
2026-12-02T11:19:13.1942991Z             "UnitCode"             = "CPS.MSA.24003.001"
2026-12-02T11:19:13.1943263Z             "Workload"             = "MyTenneT-acc1"
2026-12-02T11:19:13.1943531Z             "module"               = "azure-kubernetes-service"
2026-12-02T11:19:13.1943780Z         }
2026-12-02T11:19:13.1944066Z         [90m# (4 unchanged attributes hidden)[0m[0m
2026-12-02T11:19:13.1944321Z     }
2026-12-02T11:19:13.1944400Z 
2026-12-02T11:19:13.1944881Z [1m  # module.aks.module.backup[0].azurerm_monitor_metric_alert.bkp_backup_alert[0m will be updated in-place
2026-12-02T11:19:13.1945303Z [0m  [33m~[0m[0m resource "azurerm_monitor_metric_alert" "bkp_backup_alert" {
2026-12-02T11:19:13.1945758Z         id                       = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Insights/metricAlerts/backup-alert"
2026-12-02T11:19:13.1946126Z         name                     = "backup-alert"
2026-12-02T11:19:13.1946408Z       [33m~[0m[0m tags                     = {
2026-12-02T11:19:13.1946670Z             "ApplicationName"      = "MyTenneT"
2026-12-02T11:19:13.1946940Z             "ApproverContact"      = "coos.walinga@tennet.eu"
2026-12-02T11:19:13.1947239Z             "BusinessContact"      = "carry.block@tennet.eu"
2026-12-02T11:19:13.1947608Z           [33m~[0m[0m "BusinessLevel"        = "non-critical" [33m->[0m[0m "Non-critical"
2026-12-02T11:19:13.1947923Z             "BusinessUnit"         = "BTO-SM-CA"
2026-12-02T11:19:13.1948173Z             "CMDB-ID"              = "BA00098"
2026-12-02T11:19:13.1948443Z             "CostCentre"           = "I-1000110-13-07-01"
2026-12-02T11:19:13.1948703Z             "CreatedBy"            = "terraform"
2026-12-02T11:19:13.1948973Z             "DataClassification"   = "C3 I3 A3"
2026-12-02T11:19:13.1949230Z             "DateCreated"          = "01-08-2025"
2026-12-02T11:19:13.1949502Z             "DisasterRecovery"     = "false"
2026-12-02T11:19:13.1949754Z             "Environment"          = "Acceptance"
2026-12-02T11:19:13.1950035Z             "IaaSUpdateSchedule"   = "1month3wednesday"
2026-12-02T11:19:13.1950391Z           [33m~[0m[0m "OperationsCommitment" = "MCP_STACK" [33m->[0m[0m "MCP_RUN"
2026-12-02T11:19:13.1950717Z             "OperationsContact"    = "team.thechallengers@tennet.eu"
2026-12-02T11:19:13.1951055Z           [33m~[0m[0m "OrgCode"              = "ten" [33m->[0m[0m "Ten"
2026-12-02T11:19:13.1951427Z             "Owner"                = "emma.van.der.veen@tennet.eu"
2026-12-02T11:19:13.1951797Z           [31m-[0m[0m "OwnerEmail"           = "emma.van.der.veen@tennet.eu" [90m-> null[0m[0m
2026-12-02T11:19:13.1952109Z             "RegionName"           = "Netherlands"
2026-12-02T11:19:13.1952379Z             "ServiceClass"         = "Bronze"
2026-12-02T11:19:13.1952642Z             "ServiceType"          = "CPS.MSA.24004.001"
2026-12-02T11:19:13.1952920Z             "SolutionGroup"        = "CAP MCP"
2026-12-02T11:19:13.1953181Z             "UnitCode"             = "CPS.MSA.24003.001"
2026-12-02T11:19:13.1953456Z             "Workload"             = "MyTenneT-acc1"
2026-12-02T11:19:13.1953721Z             "module"               = "azure-kubernetes-service"
2026-12-02T11:19:13.1953974Z         }
2026-12-02T11:19:13.1954258Z         [90m# (10 unchanged attributes hidden)[0m[0m
2026-12-02T11:19:13.1954390Z 
2026-12-02T11:19:13.1954751Z         [90m# (2 unchanged blocks hidden)[0m[0m
2026-12-02T11:19:13.1955012Z     }
2026-12-02T11:19:13.1955093Z 
2026-12-02T11:19:13.1955481Z [1m  # module.aks.module.backup[0].azurerm_monitor_metric_alert.bkp_restore_alert[0m will be updated in-place
2026-12-02T11:19:13.1955903Z [0m  [33m~[0m[0m resource "azurerm_monitor_metric_alert" "bkp_restore_alert" {
2026-12-02T11:19:13.1956365Z         id                       = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Insights/metricAlerts/restore-alert"
2026-12-02T11:19:13.1956822Z         name                     = "restore-alert"
2026-12-02T11:19:13.1957114Z       [33m~[0m[0m tags                     = {
2026-12-02T11:19:13.1957381Z             "ApplicationName"      = "MyTenneT"
2026-12-02T11:19:13.1957655Z             "ApproverContact"      = "coos.walinga@tennet.eu"
2026-12-02T11:19:13.1958058Z           [33m~[0m[0m "BusinessContact"      = "carry.block@tennet.eu " [33m->[0m[0m "carry.block@tennet.eu"
2026-12-02T11:19:13.1958461Z           [33m~[0m[0m "BusinessLevel"        = "non-critical" [33m->[0m[0m "Non-critical"
2026-12-02T11:19:13.1958769Z             "BusinessUnit"         = "BTO-SM-CA"
2026-12-02T11:19:13.1959020Z             "CMDB-ID"              = "BA00098"
2026-12-02T11:19:13.1959291Z             "CostCentre"           = "I-1000110-13-07-01"
2026-12-02T11:19:13.1959552Z             "CreatedBy"            = "terraform"
2026-12-02T11:19:13.1959830Z             "DataClassification"   = "C3 I3 A3"
2026-12-02T11:19:13.1960091Z             "DateCreated"          = "01-08-2025"
2026-12-02T11:19:13.1960356Z             "DisasterRecovery"     = "false"
2026-12-02T11:19:13.1960611Z             "Environment"          = "Acceptance"
2026-12-02T11:19:13.1960895Z             "IaaSUpdateSchedule"   = "1month3wednesday"
2026-12-02T11:19:13.1961250Z           [33m~[0m[0m "OperationsCommitment" = "MCP_STACK" [33m->[0m[0m "MCP_RUN"
2026-12-02T11:19:13.1961578Z             "OperationsContact"    = "team.thechallengers@tennet.eu"
2026-12-02T11:19:13.1961942Z           [33m~[0m[0m "OrgCode"              = "ten" [33m->[0m[0m "Ten"
2026-12-02T11:19:13.1962222Z             "Owner"                = "emma.van.der.veen@tennet.eu"
2026-12-02T11:19:13.1962602Z           [31m-[0m[0m "OwnerEmail"           = "emma.van.der.veen@tennet.eu" [90m-> null[0m[0m
2026-12-02T11:19:13.1962896Z             "RegionName"           = "Netherlands"
2026-12-02T11:19:13.1963166Z             "ServiceClass"         = "Bronze"
2026-12-02T11:19:13.1963426Z             "ServiceType"          = "CPS.MSA.24004.001"
2026-12-02T11:19:13.1963703Z             "SolutionGroup"        = "CAP MCP"
2026-12-02T11:19:13.1963958Z             "UnitCode"             = "CPS.MSA.24003.001"
2026-12-02T11:19:13.1964235Z             "Workload"             = "MyTenneT-acc1"
2026-12-02T11:19:13.1964498Z             "module"               = "azure-kubernetes-service"
2026-12-02T11:19:13.1964822Z         }
2026-12-02T11:19:13.1965110Z         [90m# (10 unchanged attributes hidden)[0m[0m
2026-12-02T11:19:13.1965364Z 
2026-12-02T11:19:13.1965652Z         [90m# (2 unchanged blocks hidden)[0m[0m
2026-12-02T11:19:13.1965903Z     }
2026-12-02T11:19:13.1965981Z 
2026-12-02T11:19:13.1966376Z [1m  # module.aks.module.backup[0].azurerm_private_endpoint.bkp_private_endpoint[0m will be [1m[31mdestroyed[0m
2026-12-02T11:19:13.1966764Z   # (because azurerm_private_endpoint.bkp_private_endpoint is not in configuration)
2026-12-02T11:19:13.1967184Z [0m  [31m-[0m[0m resource "azurerm_private_endpoint" "bkp_private_endpoint" {
2026-12-02T11:19:13.1967549Z       [31m-[0m[0m custom_dns_configs            = [] [90m-> null[0m[0m
2026-12-02T11:19:13.1968168Z       [31m-[0m[0m id                            = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/privateEndpoints/pep-nl-myte1-acc-euw-aks-001" [90m-> null[0m[0m
2026-12-02T11:19:13.1968653Z       [31m-[0m[0m location                      = "westeurope" [90m-> null[0m[0m
2026-12-02T11:19:13.1969031Z       [31m-[0m[0m name                          = "pep-nl-myte1-acc-euw-aks-001" [90m-> null[0m[0m
2026-12-02T11:19:13.1969382Z       [31m-[0m[0m network_interface             = [
2026-12-02T11:19:13.1969673Z           [31m-[0m[0m {
2026-12-02T11:19:13.1970265Z               [31m-[0m[0m id   = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/networkInterfaces/pep-nl-myte1-acc-euw-aks-001.nic.70ec583f-c30c-4d3a-8822-a047b3c3df6d"
2026-12-02T11:19:13.1970912Z               [31m-[0m[0m name = "pep-nl-myte1-acc-euw-aks-001.nic.70ec583f-c30c-4d3a-8822-a047b3c3df6d"
2026-12-02T11:19:13.1971214Z             },
2026-12-02T11:19:13.1971469Z         ] [90m-> null[0m[0m
2026-12-02T11:19:13.1971784Z       [31m-[0m[0m private_dns_zone_configs      = [
2026-12-02T11:19:13.1972066Z           [31m-[0m[0m {
2026-12-02T11:19:13.1972722Z               [31m-[0m[0m id                  = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/privateEndpoints/pep-nl-myte1-acc-euw-aks-001/privateDnsZoneGroups/deployedByPolicy/privateDnsZoneConfigs/privateDnsZone"
2026-12-02T11:19:13.1973241Z               [31m-[0m[0m name                = "privateDnsZone"
2026-12-02T11:19:13.1973808Z               [31m-[0m[0m private_dns_zone_id = "/subscriptions/3adf4f81-252a-4312-b39a-67957dcb0097/resourceGroups/rg-cf-dns-prd-euw-yjjlh-001/providers/Microsoft.Network/privateDnsZones/privatelink.blob.core.windows.net"
2026-12-02T11:19:13.1974296Z               [31m-[0m[0m record_sets         = [
2026-12-02T11:19:13.1974662Z                   [31m-[0m[0m {
2026-12-02T11:19:13.1975040Z                       [31m-[0m[0m fqdn         = "stnlmyte1accuwaks001.privatelink.blob.core.windows.net"
2026-12-02T11:19:13.1975386Z                       [31m-[0m[0m ip_addresses = [
2026-12-02T11:19:13.1975714Z                           [31m-[0m[0m "10.91.191.133",
2026-12-02T11:19:13.1975958Z                         ]
2026-12-02T11:19:13.1976282Z                       [31m-[0m[0m name         = "stnlmyte1accuwaks001"
2026-12-02T11:19:13.1976589Z                       [31m-[0m[0m ttl          = 10
2026-12-02T11:19:13.1976891Z                       [31m-[0m[0m type         = "A"
2026-12-02T11:19:13.1977119Z                     },
2026-12-02T11:19:13.1977347Z                 ]
2026-12-02T11:19:13.1977557Z             },
2026-12-02T11:19:13.1977824Z         ] [90m-> null[0m[0m
2026-12-02T11:19:13.1978186Z       [31m-[0m[0m resource_group_name           = "rg-nl-myte1-acc-euw-aks-001" [90m-> null[0m[0m
2026-12-02T11:19:13.1978924Z       [31m-[0m[0m subnet_id                     = "/subscriptions/***/resourceGroups/rg-nl-cf-myte1-acc-euw-yjjlh-001/providers/Microsoft.Network/virtualNetworks/vnet-nl-cf-myte1-acc-euw-yjjlh-001/subnets/snet-aks-pe-nl-cf-myte1-acc-euw-yjjlh-001" [90m-> null[0m[0m
2026-12-02T11:19:13.1979428Z       [31m-[0m[0m tags                          = {
2026-12-02T11:19:13.1979726Z           [31m-[0m[0m "ApplicationName"      = "MyTenneT"
2026-12-02T11:19:13.1980173Z           [31m-[0m[0m "ApproverContact"      = "coos.walinga@tennet.eu"
2026-12-02T11:19:13.1980542Z           [31m-[0m[0m "BusinessContact"      = "nick.spierings@tennet.eu"
2026-12-02T11:19:13.1980879Z           [31m-[0m[0m "BusinessLevel"        = "non-critical"
2026-12-02T11:19:13.1981219Z           [31m-[0m[0m "BusinessUnit"         = "BTO-SM-CA"
2026-12-02T11:19:13.1981537Z           [31m-[0m[0m "CMDB-ID"              = "APP0495"
2026-12-02T11:19:13.1981881Z           [31m-[0m[0m "CostCentre"           = "I-1000110-13-07-01"
2026-12-02T11:19:13.1982204Z           [31m-[0m[0m "CreatedBy"            = "terraform"
2026-12-02T11:19:13.1982536Z           [31m-[0m[0m "DataClassification"   = "C3 I3 A3"
2026-12-02T11:19:13.1982855Z           [31m-[0m[0m "DateCreated"          = "01-08-2025"
2026-12-02T11:19:13.1983186Z           [31m-[0m[0m "DisasterRecovery"     = "false"
2026-12-02T11:19:13.1983501Z           [31m-[0m[0m "Environment"          = "Acceptance"
2026-12-02T11:19:13.1983846Z           [31m-[0m[0m "IaaSUpdateSchedule"   = "1month3wednesday"
2026-12-02T11:19:13.1984174Z           [31m-[0m[0m "OperationsCommitment" = "MCP_STACK"
2026-12-02T11:19:13.1984617Z           [31m-[0m[0m "OperationsContact"    = "team.thechallengers@tennet.eu"
2026-12-02T11:19:13.1984947Z           [31m-[0m[0m "OrgCode"              = "ten"
2026-12-02T11:19:13.1985369Z           [31m-[0m[0m "Owner"                = "emma.van.der.veen@tennet.eu"
2026-12-02T11:19:13.1985794Z           [31m-[0m[0m "OwnerEmail"           = "coos.walinga@tennet.eu,nick.spierings@tennet.eu,emma.van.der.veen@tennet.eu"
2026-12-02T11:19:13.1986200Z           [31m-[0m[0m "RegionName"           = "Netherlands"
2026-12-02T11:19:13.1986526Z           [31m-[0m[0m "ServiceClass"         = "Bronze"
2026-12-02T11:19:13.1986852Z           [31m-[0m[0m "ServiceType"          = "CPS.MSA.24004.001"
2026-12-02T11:19:13.1987198Z           [31m-[0m[0m "SolutionGroup"        = "CAP MCP"
2026-12-02T11:19:13.1987522Z           [31m-[0m[0m "UnitCode"             = "CPS.MSA.24003.001"
2026-12-02T11:19:13.1987861Z           [31m-[0m[0m "Workload"             = "MyTenneT-acc1"
2026-12-02T11:19:13.1988224Z           [31m-[0m[0m "module"               = "azure-kubernetes-service"
2026-12-02T11:19:13.1988535Z         } [90m-> null[0m[0m
2026-12-02T11:19:13.1988836Z         [90m# (1 unchanged attribute hidden)[0m[0m
2026-12-02T11:19:13.1988966Z 
2026-12-02T11:19:13.1989240Z       [31m-[0m[0m private_dns_zone_group {
2026-12-02T11:19:13.1989899Z           [31m-[0m[0m id                   = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/privateEndpoints/pep-nl-myte1-acc-euw-aks-001/privateDnsZoneGroups/deployedByPolicy" [90m-> null[0m[0m
2026-12-02T11:19:13.1990421Z           [31m-[0m[0m name                 = "deployedByPolicy" [90m-> null[0m[0m
2026-12-02T11:19:13.1990747Z           [31m-[0m[0m private_dns_zone_ids = [
2026-12-02T11:19:13.1991308Z               [31m-[0m[0m "/subscriptions/3adf4f81-252a-4312-b39a-67957dcb0097/resourceGroups/rg-cf-dns-prd-euw-yjjlh-001/providers/Microsoft.Network/privateDnsZones/privatelink.blob.core.windows.net",
2026-12-02T11:19:13.1991739Z             ] [90m-> null[0m[0m
2026-12-02T11:19:13.1991971Z         }
2026-12-02T11:19:13.1992070Z 
2026-12-02T11:19:13.1992350Z       [31m-[0m[0m private_service_connection {
2026-12-02T11:19:13.1992698Z           [31m-[0m[0m is_manual_connection              = false [90m-> null[0m[0m
2026-12-02T11:19:13.1993098Z           [31m-[0m[0m name                              = "psc-nl-myte1-acc-euw-aks-001" [90m-> null[0m[0m
2026-12-02T11:19:13.1993734Z           [31m-[0m[0m private_connection_resource_id    = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Storage/storageAccounts/stnlmyte1accuwaks001" [90m-> null[0m[0m
2026-12-02T11:19:13.1994335Z           [31m-[0m[0m private_ip_address                = "10.91.191.133" [90m-> null[0m[0m
2026-12-02T11:19:13.1994761Z           [31m-[0m[0m subresource_names                 = [
2026-12-02T11:19:13.1995061Z               [31m-[0m[0m "blob",
2026-12-02T11:19:13.1995336Z             ] [90m-> null[0m[0m
2026-12-02T11:19:13.1995653Z             [90m# (2 unchanged attributes hidden)[0m[0m
2026-12-02T11:19:13.1995898Z         }
2026-12-02T11:19:13.1996115Z     }
2026-12-02T11:19:13.1996194Z 
2026-12-02T11:19:13.1996571Z [1m  # module.aks.module.backup[0].azurerm_storage_account.bkp_sa[0m will be [1m[31mdestroyed[0m
2026-12-02T11:19:13.1996926Z   # (because azurerm_storage_account.bkp_sa is not in configuration)
2026-12-02T11:19:13.1997298Z [0m  [31m-[0m[0m resource "azurerm_storage_account" "bkp_sa" {
2026-12-02T11:19:13.1997648Z       [31m-[0m[0m access_tier                        = "Hot" [90m-> null[0m[0m
2026-12-02T11:19:13.1998017Z       [31m-[0m[0m account_kind                       = "StorageV2" [90m-> null[0m[0m
2026-12-02T11:19:13.1998386Z       [31m-[0m[0m account_replication_type           = "ZRS" [90m-> null[0m[0m
2026-12-02T11:19:13.1998764Z       [31m-[0m[0m account_tier                       = "Standard" [90m-> null[0m[0m
2026-12-02T11:19:13.1999129Z       [31m-[0m[0m allow_nested_items_to_be_public    = true [90m-> null[0m[0m
2026-12-02T11:19:13.1999605Z       [31m-[0m[0m cross_tenant_replication_enabled   = false [90m-> null[0m[0m
2026-12-02T11:19:13.1999999Z       [31m-[0m[0m default_to_oauth_authentication    = false [90m-> null[0m[0m
2026-12-02T11:19:13.2000369Z       [31m-[0m[0m dns_endpoint_type                  = "Standard" [90m-> null[0m[0m
2026-12-02T11:19:13.2000748Z       [31m-[0m[0m https_traffic_only_enabled         = true [90m-> null[0m[0m
2026-12-02T11:19:13.2001334Z       [31m-[0m[0m id                                 = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Storage/storageAccounts/stnlmyte1accuwaks001" [90m-> null[0m[0m
2026-12-02T11:19:13.2001827Z       [31m-[0m[0m infrastructure_encryption_enabled  = false [90m-> null[0m[0m
2026-12-02T11:19:13.2002206Z       [31m-[0m[0m is_hns_enabled                     = false [90m-> null[0m[0m
2026-12-02T11:19:13.2002560Z       [31m-[0m[0m large_file_share_enabled           = false [90m-> null[0m[0m
2026-12-02T11:19:13.2002934Z       [31m-[0m[0m local_user_enabled                 = true [90m-> null[0m[0m
2026-12-02T11:19:13.2003290Z       [31m-[0m[0m location                           = "westeurope" [90m-> null[0m[0m
2026-12-02T11:19:13.2003658Z       [31m-[0m[0m min_tls_version                    = "TLS1_2" [90m-> null[0m[0m
2026-12-02T11:19:13.2004023Z       [31m-[0m[0m name                               = "stnlmyte1accuwaks001" [90m-> null[0m[0m
2026-12-02T11:19:13.2004396Z       [31m-[0m[0m nfsv3_enabled                      = false [90m-> null[0m[0m
2026-12-02T11:19:13.2004860Z       [31m-[0m[0m primary_access_key                 = (sensitive value) [90m-> null[0m[0m
2026-12-02T11:19:13.2005255Z       [31m-[0m[0m primary_blob_connection_string     = (sensitive value) [90m-> null[0m[0m
2026-12-02T11:19:13.2005722Z       [31m-[0m[0m primary_blob_endpoint              = "https://stnlmyte1accuwaks001.blob.core.windows.net/" [90m-> null[0m[0m
2026-12-02T11:19:13.2006186Z       [31m-[0m[0m primary_blob_host                  = "stnlmyte1accuwaks001.blob.core.windows.net" [90m-> null[0m[0m
2026-12-02T11:19:13.2006625Z       [31m-[0m[0m primary_connection_string          = (sensitive value) [90m-> null[0m[0m
2026-12-02T11:19:13.2007066Z       [31m-[0m[0m primary_dfs_endpoint               = "https://stnlmyte1accuwaks001.dfs.core.windows.net/" [90m-> null[0m[0m
2026-12-02T11:19:13.2007535Z       [31m-[0m[0m primary_dfs_host                   = "stnlmyte1accuwaks001.dfs.core.windows.net" [90m-> null[0m[0m
2026-12-02T11:19:13.2008117Z       [31m-[0m[0m primary_file_endpoint              = "https://stnlmyte1accuwaks001.file.core.windows.net/" [90m-> null[0m[0m
2026-12-02T11:19:13.2008577Z       [31m-[0m[0m primary_file_host                  = "stnlmyte1accuwaks001.file.core.windows.net" [90m-> null[0m[0m
2026-12-02T11:19:13.2008992Z       [31m-[0m[0m primary_location                   = "westeurope" [90m-> null[0m[0m
2026-12-02T11:19:13.2009428Z       [31m-[0m[0m primary_queue_endpoint             = "https://stnlmyte1accuwaks001.queue.core.windows.net/" [90m-> null[0m[0m
2026-12-02T11:19:13.2009909Z       [31m-[0m[0m primary_queue_host                 = "stnlmyte1accuwaks001.queue.core.windows.net" [90m-> null[0m[0m
2026-12-02T11:19:13.2010373Z       [31m-[0m[0m primary_table_endpoint             = "https://stnlmyte1accuwaks001.table.core.windows.net/" [90m-> null[0m[0m
2026-12-02T11:19:13.2010846Z       [31m-[0m[0m primary_table_host                 = "stnlmyte1accuwaks001.table.core.windows.net" [90m-> null[0m[0m
2026-12-02T11:19:13.2011332Z       [31m-[0m[0m primary_web_endpoint               = "https://stnlmyte1accuwaks001.z6.web.core.windows.net/" [90m-> null[0m[0m
2026-12-02T11:19:13.2011790Z       [31m-[0m[0m primary_web_host                   = "stnlmyte1accuwaks001.z6.web.core.windows.net" [90m-> null[0m[0m
2026-12-02T11:19:13.2012202Z       [31m-[0m[0m public_network_access_enabled      = false [90m-> null[0m[0m
2026-12-02T11:19:13.2012651Z       [31m-[0m[0m queue_encryption_key_type          = "Service" [90m-> null[0m[0m
2026-12-02T11:19:13.2013080Z       [31m-[0m[0m resource_group_name                = "rg-nl-myte1-acc-euw-aks-001" [90m-> null[0m[0m
2026-12-02T11:19:13.2013476Z       [31m-[0m[0m secondary_access_key               = (sensitive value) [90m-> null[0m[0m
2026-12-02T11:19:13.2013887Z       [31m-[0m[0m secondary_connection_string        = (sensitive value) [90m-> null[0m[0m
2026-12-02T11:19:13.2014273Z       [31m-[0m[0m sftp_enabled                       = false [90m-> null[0m[0m
2026-12-02T11:19:13.2014707Z       [31m-[0m[0m shared_access_key_enabled          = true [90m-> null[0m[0m
2026-12-02T11:19:13.2015102Z       [31m-[0m[0m table_encryption_key_type          = "Service" [90m-> null[0m[0m
2026-12-02T11:19:13.2015426Z       [31m-[0m[0m tags                               = {
2026-12-02T11:19:13.2015745Z           [31m-[0m[0m "ApplicationName"      = "MyTenneT"
2026-12-02T11:19:13.2016085Z           [31m-[0m[0m "ApproverContact"      = "coos.walinga@tennet.eu"
2026-12-02T11:19:13.2016456Z           [31m-[0m[0m "BusinessContact"      = "nick.spierings@tennet.eu"
2026-12-02T11:19:13.2016801Z           [31m-[0m[0m "BusinessLevel"        = "non-critical"
2026-12-02T11:19:13.2017135Z           [31m-[0m[0m "BusinessUnit"         = "BTO-SM-CA"
2026-12-02T11:19:13.2017441Z           [31m-[0m[0m "CMDB-ID"              = "APP0495"
2026-12-02T11:19:13.2017779Z           [31m-[0m[0m "CostCentre"           = "I-1000110-13-07-01"
2026-12-02T11:19:13.2018099Z           [31m-[0m[0m "CreatedBy"            = "terraform"
2026-12-02T11:19:13.2018430Z           [31m-[0m[0m "DataClassification"   = "C3 I3 A3"
2026-12-02T11:19:13.2018753Z           [31m-[0m[0m "DateCreated"          = "01-08-2025"
2026-12-02T11:19:13.2019080Z           [31m-[0m[0m "DisasterRecovery"     = "false"
2026-12-02T11:19:13.2019410Z           [31m-[0m[0m "Environment"          = "Acceptance"
2026-12-02T11:19:13.2019745Z           [31m-[0m[0m "IaaSUpdateSchedule"   = "1month3wednesday"
2026-12-02T11:19:13.2020091Z           [31m-[0m[0m "OperationsCommitment" = "MCP_STACK"
2026-12-02T11:19:13.2020442Z           [31m-[0m[0m "OperationsContact"    = "team.thechallengers@tennet.eu"
2026-12-02T11:19:13.2020787Z           [31m-[0m[0m "OrgCode"              = "ten"
2026-12-02T11:19:13.2021114Z           [31m-[0m[0m "Owner"                = "emma.van.der.veen@tennet.eu"
2026-12-02T11:19:13.2021553Z           [31m-[0m[0m "OwnerEmail"           = "coos.walinga@tennet.eu,nick.spierings@tennet.eu,emma.van.der.veen@tennet.eu"
2026-12-02T11:19:13.2022012Z           [31m-[0m[0m "RegionName"           = "Netherlands"
2026-12-02T11:19:13.2022338Z           [31m-[0m[0m "ServiceClass"         = "Bronze"
2026-12-02T11:19:13.2022661Z           [31m-[0m[0m "ServiceType"          = "CPS.MSA.24004.001"
2026-12-02T11:19:13.2022995Z           [31m-[0m[0m "SolutionGroup"        = "CAP MCP"
2026-12-02T11:19:13.2023321Z           [31m-[0m[0m "UnitCode"             = "CPS.MSA.24003.001"
2026-12-02T11:19:13.2023659Z           [31m-[0m[0m "Workload"             = "MyTenneT-acc1"
2026-12-02T11:19:13.2023990Z           [31m-[0m[0m "module"               = "azure-kubernetes-service"
2026-12-02T11:19:13.2024305Z         } [90m-> null[0m[0m
2026-12-02T11:19:13.2024685Z         [90m# (57 unchanged attributes hidden)[0m[0m
2026-12-02T11:19:13.2024821Z 
2026-12-02T11:19:13.2025107Z       [31m-[0m[0m blob_properties {
2026-12-02T11:19:13.2025459Z           [31m-[0m[0m change_feed_enabled           = false [90m-> null[0m[0m
2026-12-02T11:19:13.2025840Z           [31m-[0m[0m change_feed_retention_in_days = 0 [90m-> null[0m[0m
2026-12-02T11:19:13.2026210Z           [31m-[0m[0m last_access_time_enabled      = false [90m-> null[0m[0m
2026-12-02T11:19:13.2026586Z           [31m-[0m[0m versioning_enabled            = false [90m-> null[0m[0m
2026-12-02T11:19:13.2026997Z             [90m# (1 unchanged attribute hidden)[0m[0m
2026-12-02T11:19:13.2027255Z         }
2026-12-02T11:19:13.2027334Z 
2026-12-02T11:19:13.2027617Z       [31m-[0m[0m network_rules {
2026-12-02T11:19:13.2027912Z           [31m-[0m[0m bypass                     = [
2026-12-02T11:19:13.2028217Z               [31m-[0m[0m "AzureServices",
2026-12-02T11:19:13.2028494Z             ] [90m-> null[0m[0m
2026-12-02T11:19:13.2028831Z           [31m-[0m[0m default_action             = "Allow" [90m-> null[0m[0m
2026-12-02T11:19:13.2029166Z           [31m-[0m[0m ip_rules                   = [] [90m-> null[0m[0m
2026-12-02T11:19:13.2029527Z           [31m-[0m[0m virtual_network_subnet_ids = [] [90m-> null[0m[0m
2026-12-02T11:19:13.2029652Z 
2026-12-02T11:19:13.2029940Z           [31m-[0m[0m private_link_access {
2026-12-02T11:19:13.2030492Z               [31m-[0m[0m endpoint_resource_id = "/subscriptions/***/providers/Microsoft.Security/datascanners/storageDataScanner" [90m-> null[0m[0m
2026-12-02T11:19:13.2030991Z               [31m-[0m[0m endpoint_tenant_id   = "***" [90m-> null[0m[0m
2026-12-02T11:19:13.2031262Z             }
2026-12-02T11:19:13.2031473Z         }
2026-12-02T11:19:13.2031566Z 
2026-12-02T11:19:13.2031831Z       [31m-[0m[0m queue_properties {
2026-12-02T11:19:13.2032141Z           [31m-[0m[0m hour_metrics {
2026-12-02T11:19:13.2032463Z               [31m-[0m[0m enabled               = false [90m-> null[0m[0m
2026-12-02T11:19:13.2032817Z               [31m-[0m[0m include_apis          = false [90m-> null[0m[0m
2026-12-02T11:19:13.2033182Z               [31m-[0m[0m retention_policy_days = 0 [90m-> null[0m[0m
2026-12-02T11:19:13.2033520Z               [31m-[0m[0m version               = "1.0" [90m-> null[0m[0m
2026-12-02T11:19:13.2033773Z             }
2026-12-02T11:19:13.2034027Z           [31m-[0m[0m logging {
2026-12-02T11:19:13.2034352Z               [31m-[0m[0m delete                = false [90m-> null[0m[0m
2026-12-02T11:19:13.2034775Z               [31m-[0m[0m read                  = false [90m-> null[0m[0m
2026-12-02T11:19:13.2035130Z               [31m-[0m[0m retention_policy_days = 0 [90m-> null[0m[0m
2026-12-02T11:19:13.2035471Z               [31m-[0m[0m version               = "1.0" [90m-> null[0m[0m
2026-12-02T11:19:13.2035825Z               [31m-[0m[0m write                 = false [90m-> null[0m[0m
2026-12-02T11:19:13.2036070Z             }
2026-12-02T11:19:13.2036354Z           [31m-[0m[0m minute_metrics {
2026-12-02T11:19:13.2036783Z               [31m-[0m[0m enabled               = false [90m-> null[0m[0m
2026-12-02T11:19:13.2037136Z               [31m-[0m[0m include_apis          = false [90m-> null[0m[0m
2026-12-02T11:19:13.2037482Z               [31m-[0m[0m retention_policy_days = 0 [90m-> null[0m[0m
2026-12-02T11:19:13.2037837Z               [31m-[0m[0m version               = "1.0" [90m-> null[0m[0m
2026-12-02T11:19:13.2038083Z             }
2026-12-02T11:19:13.2038304Z         }
2026-12-02T11:19:13.2038380Z 
2026-12-02T11:19:13.2038664Z       [31m-[0m[0m share_properties {
2026-12-02T11:19:13.2038955Z           [31m-[0m[0m retention_policy {
2026-12-02T11:19:13.2039283Z               [31m-[0m[0m days = 7 [90m-> null[0m[0m
2026-12-02T11:19:13.2039521Z             }
2026-12-02T11:19:13.2039739Z         }
2026-12-02T11:19:13.2039987Z     }
2026-12-02T11:19:13.2040086Z 
2026-12-02T11:19:13.2040447Z [1m  # module.aks.module.backup[0].time_sleep.wait_for_backupinstance[0m will be [1m[31mdestroyed[0m
2026-12-02T11:19:13.2040830Z   # (because time_sleep.wait_for_backupinstance is not in configuration)
2026-12-02T11:19:13.2041200Z [0m  [31m-[0m[0m resource "time_sleep" "wait_for_backupinstance" {
2026-12-02T11:19:13.2041575Z       [31m-[0m[0m create_duration = "570s" [90m-> null[0m[0m
2026-12-02T11:19:13.2042060Z       [31m-[0m[0m id              = "2026-01-13T16:15:09Z" [90m-> null[0m[0m
2026-12-02T11:19:13.2042518Z       [31m-[0m[0m triggers        = {
2026-12-02T11:19:13.2043111Z           [31m-[0m[0m "private_endpoint_id" = "/subscriptions/***/resourceGroups/rg-nl-myte1-acc-euw-aks-001/providers/Microsoft.Network/privateEndpoints/pep-nl-myte1-acc-euw-aks-001"
2026-12-02T11:19:13.2043530Z         } [90m-> null[0m[0m
2026-12-02T11:19:13.2043770Z     }
2026-12-02T11:19:13.2043848Z 
2026-12-02T11:19:13.2044211Z [1m  # module.aks.module.backup[0].time_sleep.wait_for_rbac_propagation[0m will be created
2026-12-02T11:19:13.2044700Z [0m  [32m+[0m[0m resource "time_sleep" "wait_for_rbac_propagation" {
2026-12-02T11:19:13.2045045Z       [32m+[0m[0m create_duration = "180s"
2026-12-02T11:19:13.2045375Z       [32m+[0m[0m id              = (known after apply)
2026-12-02T11:19:13.2045611Z     }
2026-12-02T11:19:13.2045710Z 
2026-12-02T11:19:13.2045996Z [1mPlan:[0m 4 to add, 21 to change, 3 to destroy.
2026-12-02T11:19:13.2046343Z [0m[33m╷[0m[0m
2026-12-02T11:19:13.2046678Z [33m│[0m [0m[1m[33mWarning: [0m[0m[1mArgument is deprecated[0m
2026-12-02T11:19:13.2046988Z [33m│[0m [0m
2026-12-02T11:19:13.2047314Z [33m│[0m [0m[0m  with module.aks.azurerm_application_gateway.appgw,
2026-12-02T11:19:13.2047757Z [33m│[0m [0m  on .terraform/modules/aks/appgw.tf line 313, in resource "azurerm_application_gateway" "appgw":
2026-12-02T11:19:13.2048162Z [33m│[0m [0m 313:   enable_http2 = [4mvar.appgw_enable_http2[0m[0m
2026-12-02T11:19:13.2048468Z [33m│[0m [0m
2026-12-02T11:19:13.2048801Z [33m│[0m [0mthe `enable_http2` property has been deprecated in favour of the
2026-12-02T11:19:13.2049213Z [33m│[0m [0m`http2_enabled` property and will be removed in v5.0 of the AzureRM
2026-12-02T11:19:13.2049531Z [33m│[0m [0mProvider
2026-12-02T11:19:13.2049795Z [33m│[0m [0m
2026-12-02T11:19:13.2050095Z [33m│[0m [0m(and 5 more similar warnings elsewhere)
2026-12-02T11:19:13.2050386Z [33m╵[0m[0m
2026-12-02T11:19:13.2050615Z [90m
2026-12-02T11:19:13.2050984Z ─────────────────────────────────────────────────────────────────────────────[0m
2026-12-02T11:19:13.2051127Z 
2026-12-02T11:19:13.2051411Z Note: You didn't use the -out option to save this plan, so Terraform can't
2026-12-02T11:19:13.2051744Z guarantee to take exactly these actions if you run "terraform apply" now.
2026-12-02T11:19:13.2052025Z 
2026-12-02T11:19:13.2062811Z ##[section]Finishing: Terraform: plan
