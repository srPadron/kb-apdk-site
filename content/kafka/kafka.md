# Kafka

## Registrar un esquema en Schema Registry (Maven)

Con el plugin de Confluent para Maven, registra los esquemas Avro del proyecto:

```bash
mvn schema-registry:register
```

Requiere tener configurado el plugin `kafka-schema-registry-maven-plugin` en el `pom.xml` con la URL del registro.
