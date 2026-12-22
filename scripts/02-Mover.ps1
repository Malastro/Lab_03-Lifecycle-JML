# 1. Mover el objeto a la OU de Pescadería
Move-ADObject `
    -Identity "CN=Rosario Parrales,OU=Reparto,OU=Mariscos_Recio,DC=montepinar,DC=local" `
    -TargetPath "OU=Pescaderia,OU=Mariscos_Recio,DC=montepinar,DC=local"

# 2. Actualizar los atributos laborales
Set-ADUser -Identity "rparrales" `
    -Department "Pescaderia" `
    -Title "Pescadero"

# 3. Asignar el grupo correspondiente al nuevo puesto
Add-ADGroupMember -Identity "ACL-Pescaderia" -Members "rparrales"

# 4. Retirar el grupo asociado al puesto anterior
Remove-ADGroupMember -Identity "ACL-Reparto" `
    -Members "rparrales" `
    -Confirm:$false
