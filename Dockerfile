# Fase 1: compilar, testar e juntar as dependências
FROM maven:3.9-eclipse-temurin-21 AS build
WORKDIR /app
COPY pom.xml .
COPY src ./src
RUN mvn -B clean package dependency:copy-dependencies -DincludeScope=runtime

# Fase 2: imagem final, só com o Java e a aplicação
FROM eclipse-temurin:21-jre
WORKDIR /app
COPY --from=build /app/target/*.jar app.jar
COPY --from=build /app/target/dependency ./lib
ENTRYPOINT ["java", "-cp", "app.jar:lib/*", "iscteiul.ista.App"]