# PowerShell y WSL

## Variables de entorno

```powershell
$Env:PATH
$Env:JAVA_HOME
```

## Conectividad

Comprobar conexión a un host (ping avanzado):

```powershell
tnc ejemplo.com
```

Probar un puerto concreto:

```powershell
Test-NetConnection -ComputerName ejemplo.com -Port 443
```

## WSL

Apagar todas las distribuciones en ejecución:

```powershell
wsl --shutdown
```

Listar distribuciones en ejecución y terminar una concreta:

```powershell
wsl --list --running
wsl --terminate Ubuntu-24.04
```
