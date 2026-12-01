FROM eclipse-temurin:21-jdk AS build
WORKDIR /workspace
COPY gradlew settings.gradle build.gradle ./
COPY gradle ./gradle
COPY eureka-server/build.gradle ./eureka-server/build.gradle
COPY src ./src
COPY eureka-server/src ./eureka-server/src
RUN chmod +x gradlew && ./gradlew :bootJar :eureka-server:bootJar --no-daemon

FROM eclipse-temurin:21-jre AS gateway
WORKDIR /app
COPY --from=build /workspace/build/libs/*.jar ./app.jar
EXPOSE 8080
ENTRYPOINT ["java", "-jar", "/app/app.jar"]

FROM eclipse-temurin:21-jre AS eureka
WORKDIR /app
COPY --from=build /workspace/eureka-server/build/libs/*.jar ./app.jar
EXPOSE 8761
ENTRYPOINT ["java", "-jar", "/app/app.jar"]
