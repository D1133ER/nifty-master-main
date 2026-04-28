FROM maven:3.9-eclipse-temurin-21 AS builder
WORKDIR /usr/src/app
COPY pom.xml .
COPY src ./src
RUN mvn -q -DskipTests package

FROM tomcat:9.0-jdk25-temurin
RUN rm -rf /usr/local/tomcat/webapps/*
COPY --from=builder /usr/src/app/target/nifty.war /usr/local/tomcat/webapps/ROOT.war
EXPOSE 8080
CMD ["catalina.sh", "run"]
