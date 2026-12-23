# Certificados con keytool

## Listar certificados instalados

```powershell
keytool -list -v -keystore "C:\Program Files\Eclipse Adoptium\jdk-11.0.13.8-hotspot\lib\security\cacerts"
```

## Instalar un certificado

```powershell
keytool -importcert -file MI_CERTIFICADO.crt -keystore "%JAVA_HOME%\lib\security\cacerts" -alias MI_ALIAS -storepass changeit
```

> La contraseña por defecto del almacén `cacerts` suele ser `changeit`.

## Eclipse a IntelliJ

Formateador de Eclipse en IntelliJ: plugin "Eclipse Code Formatter" (JetBrains Marketplace).
