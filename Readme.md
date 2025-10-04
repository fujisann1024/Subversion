# Subversion

- 参考
  - [Subversion コンテナを Docker 上で構築](https://qiita.com/potashi_chikash/items/de712dbfb68b079cc82b#1dockerfile%E3%81%AE%E4%BD%9C%E6%88%90)

<details>

<summary>要件</summary>

- svn のプロトコルだけでなく、http,https のプロトコルでも操作可能にしたい
- セキュリティ的な要件により、通信を暗号化して https のプロトコルでやり取りしてほしいと要求があった時のため

</details>

<details>

<summary>フォルダ構成</summary>

| 作成物              | 概要                                              |
| :------------------ | :------------------------------------------------ |
| Dockerfile          | Docker のコンテナイメージをビルドするのに必要     |
| entrypoint.sh       |                                                   |
| conf/svnserve.conf  | テンプレ（各リポジトリの conf/ にコピーされます） |
| conf/authz          | テンプレ（権限制御）                              |
| conf/passwd         | テンプレ（ユーザー/パスワード）                   |
| data/repos/         | リポジトリ永続化ディレクトリ（自動生成）          |
| docker-compose.yaml | コンテナを立ち上げる際に必要                      |

</details>
