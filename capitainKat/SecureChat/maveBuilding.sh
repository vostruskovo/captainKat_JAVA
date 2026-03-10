# Build the project
mvn clean package

# Run the application
mvn spring-boot:run

# Build executable JAR
mvn package

# Run JAR
java -jar target/securechat-1.0.0.jar