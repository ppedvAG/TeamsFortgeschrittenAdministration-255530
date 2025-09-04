Connect-MicrosoftTeams

#Anwesenheit für externe Org. verbergen! Nicht für externe private Personen möglich!!!
Get-CsPrivacyConfiguration | Select-Object EnablePrivacyMode

Set-CsPrivacyConfiguration -EnablePrivacyMode $true