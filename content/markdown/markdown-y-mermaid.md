# Markdown: enlaces y diagramas

## Enlaces

Enlace a una sección del mismo documento:

```md
[Servicio B](#servicio-b)
```

Imagen relativa:

```md
![Vista del servicio](recursos/vista-servicio.png)
```

## Diagramas con Mermaid

Diagrama de secuencia:

```mermaid
sequenceDiagram
Alice ->> Bob: Hola Bob, ¿qué tal?
Bob-->>John: ¿Y tú, John?
Bob--x Alice: Bien, gracias
Note right of John: Bob tarda un rato<br/>en responder
Alice->John: John, ¿cómo estás?
```

Diagrama de flujo:

```mermaid
graph LR
A[Rectángulo] -- Texto --> B((Círculo))
A --> C(Rectángulo redondeado)
B --> D{Rombo}
C --> D
```
