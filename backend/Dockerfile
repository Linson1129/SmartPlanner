FROM maven:3.9-eclipse-temurin-21 AS build

WORKDIR /workspace
COPY pom.xml .
COPY src ./src
RUN mvn -q -DskipTests package

FROM eclipse-temurin:21-jre-jammy

RUN apt-get update \
    && apt-get install -y --no-install-recommends curl \
    && rm -rf /var/lib/apt/lists/* \
    && useradd --system --uid 10001 --create-home smartplanner

WORKDIR /app
COPY --from=build /workspace/target/smartplanner-server.jar /app/app.jar

USER smartplanner
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "/app/app.jar"]
