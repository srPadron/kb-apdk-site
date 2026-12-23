# .bashrc y Linux

## .bashrc

Tras modificar `~/.bashrc`, aplica los cambios en la sesión actual:

```bash
source ~/.bashrc
```

## Buscar archivos

```bash
find . -type f -name "*.html"
```

Sintaxis general: `find /ruta/ -type f -name "archivo-a-buscar"`.

## Renombrar archivos en lote

```bash
for f in *.txt; do echo mv "$f" "${f/.txt/.md}"; done
```

> `echo` delante de `mv` hace una simulación. Quítalo para renombrar de verdad.

## Servicios con systemd

```bash
sudo systemctl status docker
sudo systemctl start docker
sudo systemctl restart docker
sudo systemctl enable --now docker
```

## DNS

```bash
host google.com          # resolución directa
host 8.8.8.8            # resolución inversa
host -a google.com       # toda la información de registros DNS de la zona
```
