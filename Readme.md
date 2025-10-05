# Subversion

- 参考
  - [Subversion 操作](https://itsakura.com/tool-tortoisesvn)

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

<details>

<summary>用語</summary>

![イメージ](./img/arc1.drawio.png)

| 名称       | 説明                                                                                                                                                            |
| :--------- | :-------------------------------------------------------------------------------------------------------------------------------------------------------------- |
| Repository | Trunk や Branch などすべてを包括するもの。                                                                                                                      |
| Trunk      | そのプロジェクトの最新のソースが管理されるベース。基本的に Trunk を直接変更してはならない。                                                                     |
| Branch     | 開発を行う際に作成される作業ワーク。                                                                                                                            |
| Tag        | リリースバージョン。後で差し戻しなどを行えるよう、リリース時点の Trunk の状態を保存しておくためのもの。                                                         |
| Revision   | Commit を行った時点（セーブポイント）のこと。r1234 などと表記され、数値が増えていく。後からこの地点に戻したり、リビジョン同士で差分を出したりすることができる。 |
| Commit     | 保存する・セーブポイントを作る。この操作を行うと Revision 番号が上がる。                                                                                        |
| Merge      | SVN では大抵 Branch を Trunk に取り込むことを指す。                                                                                                             |
| Revert     | 指定した Revision の状態に戻す。                                                                                                                                |
| Checkout   | Branch などをローカルに持ってくる、最初に行う操作。                                                                                                             |
| Export     | ソースをローカルなどにダウンロードする。Checkout と違う点は、コミット情報を持たない生のファイルのみを保存するというところ。                                     |

</details>

<details>

<summary>ワークフロー</summary>

<details>

<summary>プロジェクトの作成(初回)</summary>

![プロジェクトの作成](./img/arc2.drawio.png)

</details>

<details>

<summary>ブランチの作成</summary>

![branchの作成](./img/arc3.drawio.png)

</details>

<details>

<summary>branchの編集→コミット</summary>

![branchの編集→コミット](./img/arc5.drawio.png)

</details>

<details>

<summary>trunkにマージ</summary>

![trunkにマージ](./img/arc6.drawio.png)

</details>

<details>

<summary>タグの作成</summary>

![タグの作成](./img/arc7.drawio.png)

</details>

</details>
