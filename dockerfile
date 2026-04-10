FROM openjdk:27-ea-trixie
WORKDIR /app
COPY target/eureka-0.0.1-SNAPSHOT.jar app.jar
EXPOSE 8761
ENTRYPOINT [ "java","-jar","app.jar" ]