#stage 1:Build
FROM maven:3.9-eclipse-temurin-17 AS build
WORKDIR /app
COPY pom.xml .
COPY src ./src
RUN mvn -B package

#Stage 2:Run
FROM tomcat:9.0-jdk17-temurin
COPY --from=build /app/target/sparktech-demo.war /usr/local/tomcat/webapps/ROOT.war
EXPOSE 8080