# macOS: atajos y consejos

## Atajos de teclado

| Atajo | Función |
|---|---|
| ⌘ + C | Copiar |
| ⌘ + V | Pegar |
| ⌘ + X | Cortar |
| ⌘ + Z | Deshacer |
| ⌘ + ⇧ + Z | Rehacer |
| ⌘ + Tab | Cambiar entre aplicaciones |
| ⌘ + ` | Cambiar entre ventanas de la misma aplicación |
| ⌘ + Espacio | Abrir Spotlight |
| ⌘ + Q | Cerrar aplicación |
| ⌘ + ⇧ + . | Mostrar archivos ocultos en Finder |
| ⌘ + Opción + Esc | Forzar cierre de aplicación |
| ⇧ + ⌘ + 3 | Captura de toda la pantalla |
| ⇧ + ⌘ + 4 | Captura de una parte |
| ⇧ + ⌘ + 5 | Herramientas de captura avanzadas |

## Gestos del trackpad

- Dos dedos: desplazarse.
- Pellizcar con dos dedos: zoom.
- Tres dedos hacia arriba: Mission Control.
- Tres dedos horizontales: cambiar entre espacios.

## Desinstalar aplicaciones

**Apps de la App Store (sandbox):**

1. Arrastra la app desde la carpeta Aplicaciones a la Papelera.
2. En el Finder, ve a Ir → Ir a la carpeta y abre `~/Library/Containers`.
3. Borra la carpeta asociada a la app (necesitas su ID de paquete).
4. Vacía la Papelera.

**Apps descargadas de la web del fabricante:**

1. Cierra la app.
2. Arrástrala a la Papelera (o pulsa ⌘ + Suprimir).
3. Revisa `~/Library` y elimina los archivos que contengan el nombre de la app:
   - `Application Support/`
   - `Caches/`
   - `Preferences/` (archivos `com.nombre.app.plist`)
   - `Logs/`
   - `Containers/`

Antes de borrar a mano, revisa si el fabricante ofrece un desinstalador.

## Solución de problemas

**El Mac va lento o se congela**

1. Cierra las aplicaciones que consumen muchos recursos.
2. Reinicia el equipo.
3. Revisa el Monitor de Actividad para identificar procesos problemáticos.
4. Libera espacio en disco si está casi lleno.

**Una aplicación no responde**

1. Fuerza el cierre con ⌘ + Opción + Esc.
2. Reinstala la aplicación.
3. Comprueba si hay actualizaciones disponibles.

**Teclado externo con distribución incorrecta**

Restablece la configuración del teclado:

```bash
sudo rm /Library/Preferences/com.apple.keyboardtype.plist
```

Después, cierra la terminal y reinicia el Mac. Si el teclado no es estándar, el asistente de configuración aparecerá al arrancar; pulsa la tecla a la derecha de Shift izquierdo y selecciona la distribución ISO.
