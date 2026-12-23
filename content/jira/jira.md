# JIRA: formato de texto

JIRA usa su propio lenguaje de marcado (wiki markup). Los paneles sirven para destacar bloques de texto.

## Panel simple

```
{panel:title=Mi título|borderStyle=dashed|borderColor=#ccc|titleBGColor=#F7D6C1|bgColor=#FFFFCE}
Un bloque de texto rodeado con un *panel*
y _otra_ línea
{panel}
```

## Panel con cabecera de color

```
{panel:title=Solución técnica|borderStyle=solid|borderColor=#cccccc|titleColor=#fff|titleBGColor=#011d4a|bgColor=#f2f2f2}
Texto de la solución.
{panel}
```

Referencia: la ayuda de formato de JIRA desde el menú de tu instancia (Help → Wiki markup).
