# Disney Backend Spring 🏰

ホットリロード対応のSpring Boot ディズニーファンSNS バックエンドAPI

## 🚀 特徴

- **ホットリロード**: ソースコード変更時の自動再起動
- **Spring Boot DevTools**: 開発効率向上
- **Docker対応**: 環境構築の簡素化
- **MySQL**: 本格的なデータベース
- **Spring Security**: セキュリティ対応
- **JPA/Hibernate**: O/Rマッピング

## 📋 前提条件

- Docker & Docker Compose
- Java 17+ (Docker内で実行)
- Maven (Docker内で実行)

## 🔧 セットアップ

### 1. プロジェクトクローン・移動
```bash
cd /Users/naoto/Works/disney/disney-backend-spring
```

### 2. 開発環境起動
```bash
./dev.sh
```

または直接Docker Composeで起動:
```bash
docker-compose up -d
```

### 3. ログ確認
```bash
docker-compose logs -f backend
```

## 🌐 エンドポイント

### 基本ヘルスチェック
- **GET** `http://localhost:8080/api/v1/health` - サービス状態確認
- **GET** `http://localhost:8080/api/v1/hello` - テスト用挨拶API

### データベース管理
- **phpMyAdmin**: `http://localhost:8081`
  - ユーザー: `disney_user`
  - パスワード: `disney_pass`

## 🔥 ホットリロード機能

以下の変更時に自動でアプリケーションが再起動されます：

- ✅ **Javaソースコード** (`src/main/java/`)
- ✅ **リソースファイル** (`src/main/resources/`)
- ✅ **設定ファイル** (`application.properties`)

### ホットリロード確認方法

1. アプリケーション起動後、以下のAPIにアクセス:
   ```bash
   curl http://localhost:8080/api/v1/hello
   ```

2. `HealthController.java`を編集:
   ```java
   // emojiを変更
   "emoji", "🏰✨🎭"  // 🎭を追加
   ```

3. ファイル保存後、数秒でアプリケーションが自動再起動

4. 再度APIにアクセスして変更を確認:
   ```bash
   curl http://localhost:8080/api/v1/hello
   ```

## 🗂️ プロジェクト構造

```
disney-backend-spring/
├── src/main/java/com/disney/backend/
│   ├── DisneyBackendSpringApplication.java  # メインクラス
│   ├── entity/                              # エンティティ
│   │   ├── User.java
│   │   ├── Memory.java
│   │   ├── Character.java
│   │   └── ...
│   ├── repository/                          # Repository
│   ├── service/                             # Service
│   ├── controller/                          # Controller
│   │   └── HealthController.java
│   ├── dto/                                 # DTO
│   ├── config/                              # 設定
│   │   ├── SecurityConfig.java
│   │   └── WebConfig.java
│   └── exception/                           # 例外処理
├── src/main/resources/
│   └── application.properties               # 設定ファイル
├── database/init/                           # DB初期化
│   ├── 01_schema.sql
│   └── 02_sample_data.sql
├── docker-compose.yml                       # Docker設定
├── Dockerfile                               # Docker設定
└── pom.xml                                  # Maven設定
```

## 🛠️ 開発コマンド

```bash
# 開発環境起動
./dev.sh

# サービス停止
docker-compose down

# コンテナ再ビルド
docker-compose up --build

# データベースリセット
docker-compose down -v
docker-compose up -d

# バックエンドのログのみ表示
docker-compose logs -f backend

# MySQLに直接接続
docker-compose exec mysql mysql -u disney_user -p disney_db
```

## 🐛 デバッグ

### リモートデバッグ
- ポート: `5005`
- IDE設定例 (IntelliJ IDEA):
  - Host: `localhost`
  - Port: `5005`
  - Debugger mode: `Attach to remote JVM`

### ログレベル調整
`application.properties`で設定:
```properties
logging.level.com.disney.backend=DEBUG
logging.level.org.springframework.web=DEBUG
```

## 📊 データベース

### 初期データ
サンプルデータが自動で投入されます：
- ユーザー: 4名
- キャラクター: 10体（ミッキー、ミニー等）
- メモリーズ: 5件
- プラン: 3件

### データベースアクセス
```bash
# phpMyAdmin (推奨)
http://localhost:8081

# コマンドライン
docker-compose exec mysql mysql -u disney_user -p disney_db
```

## ⚠️ トラブルシューティング

### ポート衝突
```bash
# 使用中のポート確認
lsof -i :8080
lsof -i :3306
lsof -i :8081
```

### データベース接続エラー
```bash
# MySQLサービス確認
docker-compose ps mysql

# ログ確認
docker-compose logs mysql
```

### ホットリロードが動かない場合
1. DevToolsが有効化確認:
   ```properties
   spring.devtools.restart.enabled=true
   ```

2. ボリュームマウント確認:
   ```bash
   docker-compose exec backend ls -la /app/src
   ```

## 🔄 次のステップ

1. **Repository作成**: データアクセス層の実装
2. **Service作成**: ビジネスロジックの実装
3. **Controller作成**: REST APIエンドポイントの実装
4. **認証機能**: JWT認証の実装
5. **ファイルアップロード**: 画像アップロード機能

---

**🏰 Happy Disney Development! ✨**
