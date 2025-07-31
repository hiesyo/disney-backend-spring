# ホットリロード対応のDockerfile
FROM openjdk:17-jdk-slim

# 作業ディレクトリの設定
WORKDIR /app

# Mavenのインストール
RUN apt-get update && apt-get install -y maven && rm -rf /var/lib/apt/lists/*

# pom.xmlをコピー（依存関係のキャッシュ用）
COPY pom.xml .

# 依存関係をダウンロード（キャッシュ最適化）
RUN mvn dependency:go-offline -B

# ソースコードをコピー
COPY src ./src

# 開発用の設定
ENV MAVEN_OPTS="-XX:+UseG1GC -XX:MaxGCPauseMillis=100 -XX:+UseStringDeduplication"

# ポート公開
EXPOSE 8080

# ホットリロード対応の起動コマンド
CMD ["mvn", "spring-boot:run", "-Dspring-boot.run.jvmArguments='-agentlib:jdwp=transport=dt_socket,server=y,suspend=n,address=*:5005'"]
