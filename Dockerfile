FROM eclipse-temurin:17-jre
WORKDIR /app
COPY backend.jar /app/backend.jar
COPY lib /app/lib
ENV PORT=10000
EXPOSE 10000
CMD ["java", "-cp", "backend.jar:lib/*", "com.nexora.backend.MainKt"]
