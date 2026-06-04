# Etapa 1: Construcción (Build)
FROM eclipse-temurin:17-jdk-alpine AS build
WORKDIR /app

# Copiamos todo el proyecto al contenedor
COPY . .

# Le damos permisos a Gradle y compilamos saltando los tests
RUN chmod +x gradlew
RUN ./gradlew build -x test

# Etapa 2: Ejecución (Run)
FROM eclipse-temurin:17-jre-alpine
WORKDIR /app

# Copiamos solo el archivo .jar generado en la etapa 1
COPY --from=build /app/build/libs/*SNAPSHOT.jar app.jar

# Exponemos el puerto 8080
EXPOSE 8080

# Comando para arrancar Spring Boot
ENTRYPOINT ["java", "-jar", "app.jar"]