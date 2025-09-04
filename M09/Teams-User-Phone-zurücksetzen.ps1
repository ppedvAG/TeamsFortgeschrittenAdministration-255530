#User für Phone zurücksetzen

Set-CsPhoneNumberAssignment -Identity "Hans Wurst" -EnterpriseVoiceEnabled $False

Set-CsPhoneNumberAssignment -Identity "Hans Wurst" -EnterpriseVoiceEnabled $True

#User für E-Voice aktivieren
Set-CsUser -Identity "Hans Wurst" -EnterpriseVoiceEnabled $true -HostedVoiceMail $true

#Wähltastatur einblenden
Grant-CsDialPlan -Identity "Hans Wurst" -PolicyName "KoelnDialPlan"

#für mehere User..
Get-CsUser -LdapFilter "l=Koeln" | Grant-CsDialPlan -PolicyName "KoelnDialPlan"