FROM amazoncorretto:17-alpine AS build

WORKDIR /workspace
COPY build.gradle settings.gradle gradlew ./
COPY gradle/wrapper/ gradle/wrapper/
COPY src/main/ src/main/
RUN sh ./gradlew --no-daemon bootJar

FROM amazoncorretto:17-alpine

WORKDIR /home/app
COPY --from=build /workspace/build/libs/*.jar /home/app/app.jar
USER 10001:10001
EXPOSE 8000
ENTRYPOINT ["java", "-Duser.timezone=Asia/Seoul", "-jar", "/home/app/app.jar"]
