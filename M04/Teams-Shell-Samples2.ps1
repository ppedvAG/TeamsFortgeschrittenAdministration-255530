Install-Module -Name MicrosoftTeams -Force -AllowClobber

Update-Module MicrosoftTeams #Update Teams-Modul

Uninstall-Module MicrosoftTeams

Uninstall-Module MicrosoftTeams -Allversions # Uninstall all versions of the module

Connect-MicrosoftTeams #Mit Mandant verbinden

New-Team -DisplayName "Contoso Marketing" -Description "Collaboration space for Contoso's Marketing department"

Remove-CsTeamsMeetingPolicy #Löscht eine benutzerdefinierte Richtlinie

Grant-CsTeamsMeetingPolicy #Weist einem bestimmten Benutzer eine Richtlinie zu

Set-CsTeamsMeetingPolicy #Legt bestimmte Werte für eine bestimmte Richtlinie fest

New-CsTeamsMeetingPolicy #neue Richtlinie

Get-CsTeamsMeetingPolicy #anzeigen

