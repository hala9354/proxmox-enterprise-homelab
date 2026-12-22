# ==============================================================================
# Skript: create-ad-users.ps1
# Beschreibung: Automatische Erstellung von Active Directory Benutzerkonten
# ==============================================================================

Import-Module ActiveDirectory

# Beispiel-Liste neuer Mitarbeiter
$BenutzerListe = @(
    @{ Vorname = "Max"; Nachname = "Mustermann"; Abteilung = "IT-Support"; Username = "m.mustermann" },
    @{ Vorname = "Anna"; Nachname = "Schmidt"; Abteilung = "Buchhaltung"; Username = "a.schmidt" }
)

$Domain = "homelab.local"
$OU = "OU=Mitarbeiter,DC=homelab,DC=local"
$StandardPasswort = ConvertTo-SecureString "Start2026!Secure" -AsPlainText -Force

foreach ($User in $BenutzerListe) {
    $Name = "$($User.Vorname) $($User.Nachname)"
    $UPN = "$($User.Username)@$Domain"

    if (-not (Get-ADUser -Filter "SamAccountName -eq '$($User.Username)'")) {
        New-ADUser `
            -Name $Name `
            -GivenName $User.Vorname `
            -Surname $User.Nachname `
            -SamAccountName $User.Username `
            -UserPrincipalName $UPN `
            -Department $User.Abteilung `
            -Path $OU `
            -AccountPassword $StandardPasswort `
            -ChangePasswordAtLogon $true `
            -Enabled $true

        Write-Host "[OK] Benutzer '$Name' wurde erfolgreich erstellt." -ForegroundColor Green
    } else {
        Write-Host "[INFO] Benutzer '$Name' existiert bereits." -ForegroundColor Yellow
    }
}
