

Connect-AzureAD
Connect-ExchangeOnline
Connect-IPPSSession



$grpUnifiedSetting = (Get-AzureADDirectorySetting | where -Property DisplayName -Value “Group.Unified” -EQ)
$Setting = $grpUnifiedSetting
$grpUnifiedSetting.Values

#Gruppeneinstellung erstellen 
$TemplateId = (Get-AzureADDirectorySettingTemplate | where { $_.DisplayName -eq “Group.Unified” }).Id
$Template = Get-AzureADDirectorySettingTemplate | where -Property Id -Value $TemplateId -EQ

$Setting = $Template.CreateDirectorySetting()


$Setting[“EnableMIPLabels”] = “True”


New-AzureADDirectorySetting -DirectorySetting $Setting


$Setting.Values

Connect-IPPSSession

Execute-AzureAdLabelSync

