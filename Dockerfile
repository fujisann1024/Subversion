# Subversion (svnserve) only - tiny & simple
FROM alpine:3.20

# subversion: サーバ本体 / tini: PID1のゾンビ回収 / bash: 任意 / netcat: HEALTHCHECK用 / su-exec: 権限変更
RUN apk add --no-cache subversion tini bash netcat-openbsd su-exec

# 実行ユーザー（既存の 'svn' と衝突しないように別名を使用）
# 参考: Alpine は adduser/addgroup を使う（useradd ではない）
# https://stackoverflow.com/a/49955105
RUN addgroup -S svnsvc && adduser -S -G svnsvc svnuser

# 永続ディレクトリとテンプレ配置場所
RUN install -d -o svnuser -g svnsvc -m 2775 /var/svn/repos \
 && install -d -o root -g root -m 0755 /etc/svn/templates

# テンプレ（起動時に各リポジトリの conf/ にコピー）
COPY conf/ /etc/svn/templates/

# エントリポイント
COPY entrypoint.sh /usr/local/bin/entrypoint.sh
RUN chmod +x /usr/local/bin/entrypoint.sh \
 && chown -R svnuser:svnsvc /var/svn

EXPOSE 3690

# 3690番ポートに応答があるかを確認
HEALTHCHECK --interval=30s --timeout=5s --start-period=10s --retries=5 \
  CMD sh -c "nc -z localhost 3690 || exit 1"

# Tini を PID1 で起動（公式の推奨どおり）
ENTRYPOINT ["/sbin/tini","--"]
CMD ["/usr/local/bin/entrypoint.sh"]
