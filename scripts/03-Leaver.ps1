# 1. Deshabilitar la cuenta en Active Directory
Disable-ADAccount -Identity "rparrales"

# 2. Retirar la pertenencia al grupo departamental actual
Remove-ADGroupMember -Identity "ACL-Pescaderia" `
    -Members "rparrales" `
    -Confirm:$false

# 3. Trasladar el objeto a la OU de bajas
Move-ADObject `
    -Identity "CN=Rosario Parrales,OU=Pescaderia,OU=Mariscos_Recio,DC=montepinar,DC=local" `
    -TargetPath "OU=Bajas,OU=Mariscos_Recio,DC=montepinar,DC=local"

# 4. Registrar la información de la baja
Set-ADUser -Identity "rparrales" `
    -Description "Baja efectiva - Cuenta deshabilitada mediante procedimiento IAM"
