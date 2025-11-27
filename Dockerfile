# ---- Build ----
FROM maven:3-eclipse-temurin-17 AS build
WORKDIR /app
COPY . .
RUN mvn -q -DskipTests=true clean package

# ---- Run ----
FROM eclipse-temurin:17-jre-jammy
WORKDIR /app
COPY --from=build /app/target/*.jar app.jar
EXPOSE 8080
# プロファイルは環境変数で切替（local/prod）
ENTRYPOINT ["java","-jar","/app/app.jar"]