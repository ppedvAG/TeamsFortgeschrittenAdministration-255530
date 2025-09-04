Install-Module -Name MicrosoftTeams -Force -AllowClobber

Connect-MicrosoftTeams

#neues Team erstellen
New-Team -DisplayName "Marketing" -Description "Marketing-Team" -Visibility Private

#Anzeigen einer Pol
Get-CsTeamsMeetingPolicy | ft 

#neue Pol
New-CsTeamsMeetingPolicy

#Werte in Pol einstellen
Set-CsTeamsMeetingPolicy

#Pol löschen
Remove-CsTeamsMeetingPolicy

#Pol einem User zuordnen
Grant-CsTeamsMeetingPolicy

#Team settings anzeigen oder mit set-Team ändern
Get-Team -GroupId 86e075c0-a5b2-4141-840c-06bf74d0809e | fl

#Benutzer zu Team hinzufügen oder mit -role Member bzw. Owner Berechtigungen geben
Add-TeamUser -GroupId 31f1ff6c-d48c-4f8a-b2e1-abca7fd399df -User user@....