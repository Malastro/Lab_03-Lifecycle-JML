# Definición de los atributos corporativos
$userParams = @{
    Name                  = "Rosario Parrales"
    GivenName             = "Rosario"
    Surname               = "Parrales"
    DisplayName           = "Rosario Parrales"
    SamAccountName        = "rparrales"
    UserPrincipalName     = "rparrales@malastro.onmicrosoft.com"
    Department            = "Reparto"
    Title                 = "Repartidor"
    Path                  = "OU=Reparto,OU=Mariscos_Recio,DC=montepinar,DC=local"
    AccountPassword       = (Read-Host "Contraseña temporal" -AsSecureString)
    Enabled               = $true
    ChangePasswordAtLogon = $true
}

# Creación de la identidad
New-ADUser @userParams

# Asignación del grupo de seguridad departamental
Add-ADGroupMember -Identity "ACL-Reparto" -Members "rparrales"
