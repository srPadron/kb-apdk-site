# Docker en Ubuntu

## Reiniciar el servicio

```bash
sudo service docker restart
```

## Habilitar e iniciar al arrancar

```bash
sudo systemctl enable --now docker
```

Si ya está habilitado y en ejecución, el comando no falla.
