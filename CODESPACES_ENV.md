# Codespaces / Forgeサーバー現状メモ

この文書は、別のLLMや作業者にこのリポジトリと現在のCodespaceの状態を説明するためのメモです。稼働環境の情報は **2026-12-29に現在のワークスペースで確認した時点のスナップショット** です。Codespaceの再作成・再ビルド・停止後には変わり得るため、作業前に必要な項目を確認してください。秘密鍵、アクセストークン、Codespace固有名、プレイヤー名・UUIDは記載しません。

## 要約

- Minecraft Java Edition **1.16.5** のプライベートサーバー用リポジトリです。
- サーバーソフトウェアは **Minecraft Forge 1.16.5-36.2.42**、実行要件は **Java 8** です。
- 現在のCodespaceにはJava 8、GNU Screen、playitエージェント実行ファイル `playitd` が入っています。
- Forgeサーバー本体JARと依存ライブラリはインストール済みです。ForgeインストーラーJARも残しています。
- `server/mods/` は空（`.gitkeep` のみ）で、MODやMODパックはまだ導入されていません。
- MinecraftサーバーとplayitのScreenセッションはいずれもなく、サーバーは現在起動していません。テンプレート用にワールドや生成ログ・設定類を削除済みです。
- 直近のplayit起動ログでは `account_status="email_not_verified"`、トンネル数0が報告されました。公開運用の前にplayit.ggのメール認証とTCP `25565` トンネルを確認してください。ログ自体はクリーンアップで削除済みです。
- 現在のサーバー設定はオンライン認証有効、ホワイトリスト無効です。公開トンネルを使う場合は、参加者を登録してから公開する運用にしてください。

## リポジトリの状態

- リポジトリ: `inanezu/MCServer-Forge1.16.5`
- ワークスペース: `/workspaces/MCServer-Forge1.16.5`
- 確認時のブランチ: `main`
- 確認時のHEAD: `ba78db4`
- 確認時のGit作業ツリー: `start.sh` と `server/server.properties` に未コミット変更があります。`server.properties` はForgeサーバー起動時に既定値・書式が更新されたものです。内容を確認せず破棄しないでください。
- このリポジトリはJavaのMOD開発プロジェクトではなく、Forgeサーバーの起動テンプレートです。Gradle/Mavenのサーバー用ビルドプロジェクトはありません。

### 主なファイル

- `devcontainer.json` と `.devcontainer/devcontainer.json`: Codespaces / Dev Container設定。内容は同じです。変更する際は両方を揃え、コンテナーを再ビルドしてください。
- `start.sh`: ForgeサーバーとplayitをScreenで起動するPOSIX shellスクリプト。
- `初回起動.txt`: 日本語の初回起動手順。
- `server/forge-1.16.5-36.2.42-installer.jar`: リポジトリに含まれるForgeインストーラー（約7.5 MB）。
- `server/forge-1.16.5-36.2.42.jar` と `server/libraries/`: インストール済みForgeサーバー本体と依存ライブラリ。次回起動時にインストール工程は通常スキップされます。
- `server/mods/`: 追加MODの配置先。現状は空です。
- `server/server.properties`: ゲーム・ネットワーク設定。
- `server/eula.txt`: 現状 `eula=true`。EULAへの同意が適切に済んでいることを運用者が確認してください。
- `server/ops.json`: 現状は2人のオペレーターが登録されています。識別情報はこの文書には転記していません。
- `server/usercache.json`: 存在し、プレイヤー識別情報を含む可能性があります。
- `server/whitelist.json`, `server/banned-players.json`, `server/banned-ips.json`: 現状はいずれも空です。

`start.sh` とForgeインストーラーはGit上で実行ビットなし（mode `100644`）です。初回起動手順どおり、リポジトリのルートで `chmod +x start.sh` を実行してから起動してください。

## 現在のCodespace（確認時点）

- Codespaces上で動作しています。OSはUbuntu 26.04.1 LTS、アーキテクチャはx86_64です。
- カーネル表示: Linux 6.8.0-1073-azure。
- Java: Eclipse Temurin OpenJDK `1.8.0_514`（64-bit Server VM）。
- GNU Screen: `4.09.01`。
- playit実行ファイル: `playitd` がPATH上にあります。
- CPU: 環境から2論理CPUが見えています。
- メモリー: 合計約7.8 GiB、確認時点で利用可能約5.8 GiB。Swapはありません。
- ワークスペースのファイルシステム: 約32 GiB、確認時点の空き約29 GiB。

これらはCodespaceに割り当てられたリソースであり、専用の本番サーバーの性能や常時稼働を示すものではありません。特にMODパックを導入すると、メモリーとCPUが制約になり得ます。

### 起動・インストール状況

直近の起動確認後、テンプレートとして再利用しやすいよう生成データをクリーンアップしました。現在の状態:

- Forgeサーバー本体JAR `server/forge-1.16.5-36.2.42.jar` と `server/libraries/` は存在します。
- `server/world/`、`server/logs/`、`server/config/`、`server/defaultconfigs/` はありません。新しいワールドや必要な生成設定は次回起動時に作成されます。
- `server/minecraft_server.1.16.5.jar`（インストーラーが生成したvanilla jar）と `server/playit.log` は削除済みです。
- `minecraft` / `playit` Screenセッションはなく、両プロセスとも停止しています。
- `server/mods/` にあるのは `.gitkeep` だけです。

Forge本体・ライブラリは残っているため、次回の起動では通常それらを再ダウンロードしません。ワールド生成と初回サーバー設定には引き続き時間がかかります。

## Dev Containerと起動前提

両方のDev Container設定は、Ubuntuベースイメージ `mcr.microsoft.com/devcontainers/base:ubuntu` とJava featureのJava 8を指定しています。Maven/Gradleのインストールは無効です。`postCreateCommand` は `screen`、`curl`、`gnupg` をaptでインストールし、playit公式APTリポジトリを登録して `playit` をインストールする設定です。現在のCodespaceでは少なくとも `screen` と `playitd` が実際に利用可能です。

起動時には、次の全てが必要です。

1. Codespaces secret `PLAYIT_SECRET` が利用可能であること。秘密値はソース、ログ、共有文書へ書かないでください。起動前にsecretのスコープと対象リポジトリの許可を確認してください。
2. Java 8、`screen`、`playitd` が利用可能であること。
3. playit.gg側で、このエージェントにMinecraft Java用TCPトンネルを設定し、転送先ポートを `25565` にしてあること。
4. Forge本体がない場合、インストーラーが必要なファイルをダウンロードできるネットワーク接続があること。

`PLAYIT_SECRET` は共有エージェントに結び付くため、同じ固定アドレスを利用するCodespaceを複数同時に起動しないでください。Codespaces secretのスコープ（個人またはOrganization）と、利用対象リポジトリへのアクセス許可も確認してください。

## 起動スクリプトの動作

リポジトリのルートから次を実行します。

```sh
chmod +x start.sh
./start.sh
```

`start.sh` は概ね次の順で処理します。

1. `server/` に移動し、`PLAYIT_SECRET`、Java 8、`screen`、`playitd` を検査します。
2. MinecraftのScreenセッションが既に存在する場合は二重起動を避けて終了します。
3. Forgeサーバー本体がなければ、同梱インストーラーに `--installServer` を指定してForgeと必要ファイルをセットアップします。
4. `playit` というScreenセッションで `playitd` を起動します（既に存在する場合は再起動しません）。IPCソケットには `/tmp/playit.sock` を使い、ログは `server/playit.log` に出力します。
5. `minecraft` というScreenセッションでForgeを `nogui` 起動します。
6. Minecraftコンソールに接続します。コンソールからデタッチしてもScreenセッション内のサーバーは継続します。

スクリプトのJavaオプションは `-Xms2G -Xmx6G` です。現在見えているメモリー約7.8 GiBのうち最大6 GiBをJavaヒープに使用する設定で、OS・Codespace・playit・Forgeの非ヒープ領域も必要です。大きなMODパックを選ぶ前に、パックの推奨メモリーを確認し、このCodespaceの資源内で無理がないか検討してください。

### Screen操作

- サーバーコンソールへの接続: `screen -r minecraft`
- コンソールから離れてサーバーを動かし続ける: `Ctrl+A` の後に `D`
- サーバーを正常停止: コンソールで `stop`
- playitのコンソールを見る: `screen -r playit`
- Screenセッション一覧: `screen -ls`

起動前に `screen -ls` を確認し、Minecraftセッションが既に動いている場合は `./start.sh` を再実行せず、既存コンソールへ接続してください。Codespaceを停止すると、その中のサーバーとトンネルも停止し、接続できなくなります。
playitの状態確認時に `email_not_verified` やトンネル数0が出る場合、playit.ggのアカウント認証とトンネル設定を確認してください。

## 現在のMinecraft設定

`server/server.properties` の主要値は以下です。

| 項目 | 現在値 |
|---|---|
| サーバーポート | `25565`（`server-ip` は空欄） |
| 最大プレイヤー数 | `20` |
| ゲームモード / 難易度 | `survival` / `easy` |
| 描画距離 | `10` |
| PvP | 有効 |
| オンライン認証 | 有効 |
| ホワイトリスト | 無効 |
| ネザー / 構造物生成 | 有効 / 有効 |
| ワールド名 / 種別 | `world` / `default` |
| スポーン保護 | `16` |
| RCON | 無効 |
| MOTD | `A Minecraft Server` |

playitの公開アドレスを使うなら、信頼できる参加者を `whitelist add <Minecraftユーザー名>` で登録し、`whitelist on` にしてから接続を案内してください。設定変更後はサーバーを通常の手順で再起動します。

## MODパック導入時に確認すること

- パックが **Minecraft 1.16.5** および **Forge 36.2.x** 向けか確認してください。別のMinecraft/Forge世代を要求する場合、現行テンプレートのままでは起動できません。
- MODパックの配布元が指定するサーバーファイルを優先してください。クライアント専用MODをサーバーへ入れず、依存MOD・必須ライブラリ・設定ファイルも含めて整合させます。
- `server/mods/` に入れるMODは対象バージョンに合うJARに限ります。ForgeインストーラーJARはここへ置きません。
- マルチプレイではクライアントとサーバーのMOD構成・バージョンを揃える必要があります（クライアント専用MODなどの例外は各MODの説明に従います）。
- 初回起動後のログで依存関係・メモリー不足・競合を確認してください。ワールド生成MODや設定を変更する前に、ワールドへの影響とバックアップ方法を確認してください。
- 大きなMODパックでは、2論理CPUと約7.8 GiBのメモリー、`-Xmx6G` の割当てがボトルネックになる可能性があります。

## Git管理とデータ保護

`.gitignore` はワールド（`world` / `world_nether` / `world_the_end`）、ログ、キャッシュ、ライブラリ、バージョン情報、クラッシュレポート、Forgeインストーラーログ、生成されるForgeサーバーJARを除外します。生成データを追加する前に、必ず `.gitignore` を確認してください。

一方、`server/ops.json`、`server/usercache.json`、`server/server.properties`、`server/eula.txt` など一部のプレイヤー状態・運用設定ファイルは現在Git管理対象です。プレイヤー名・UUIDや秘密情報を含む差分を共有・コミットしないようにし、管理対象に含める必要がないデータは運用方針を確認してください。既存のワールド、ログ、プレイヤー状態、設定を明示的な依頼なしに削除しないでください。

今回のテンプレート用クリーンアップでは生成ワールド、ログ、`config/`、`defaultconfigs/`、生成vanilla jar、playitログを削除し、Forgeサーバー本体・ライブラリと既存の運用設定ファイルは保持しました。`server/server.properties` は起動時にForgeが更新した変更を含むため、無断で初期化しないでください。

## 次の作業者 / LLM向け注意

- このサーバーにはMODパックとワールドがありません。Forgeサーバー本体とライブラリはインストール済みですが、プロセスは停止中です。テンプレートを「既に稼働中のMODサーバー」と誤認しないでください。
- 既存のForge 1.16.5-36.2.42とJava 8を維持するのか、選定するMODパックに合わせて世代ごと変更するのか、導入前に確認してください。
- サーバー起動はネットワーク利用・依存ファイルのダウンロード・ワールド作成などの副作用があるため、実行前にsecret、トンネル、二重起動の有無を確認してください。
- 資格情報やCodespaces secretの値を出力・記録せず、公開トンネルを使う際はホワイトリストを有効にしてください。
