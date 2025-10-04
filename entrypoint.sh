#!/usr/bin/env bash
# エラー・未定義変数・パイプ失敗で即終了する安全設定。
set -euo pipefail

# 環境変数（デフォルト）
REALM="${REALM:-SVN Repository}" # 認証プロンプトに表示される“領域名”
INIT_REPOS="${INIT_REPOS:-project}" # 初期リポジトリ名

log() { printf '[entrypoint] %s\n' "$*" ; }

# リポジトリ作成関数
create_repo() {
  local name="$1"
  local root="/var/svn/repos"
  local repo_dir="${root}/${name}"

  if [ -d "${repo_dir}" ] && [ -d "${repo_dir}/db" ]; then
    log "repo exists: ${name}"
    return 0
  fi

  log "creating repo: ${name}"
  svnadmin create "${repo_dir}"

  # conf テンプレを配置
  cp -f /etc/svn/templates/svnserve.conf "${repo_dir}/conf/svnserve.conf"
  cp -f /etc/svn/templates/passwd       "${repo_dir}/conf/passwd"
  cp -f /etc/svn/templates/authz        "${repo_dir}/conf/authz"

  # realm を差し替え
  sed -i "s|^realm = .*|realm = ${REALM}|g" "${repo_dir}/conf/svnserve.conf"

  # 初期ユーザーを追加（任意）
  if [ -n "${SVN_USER:-}" ] && [ -n "${SVN_PASSWORD:-}" ]; then
    if ! grep -qE "^${SVN_USER}[[:space:]]*=" "${repo_dir}/conf/passwd"; then
      echo "${SVN_USER} = ${SVN_PASSWORD}" >> "${repo_dir}/conf/passwd"
      log "added user to ${name}: ${SVN_USER}"
    fi
  fi

  # 権限
  chown -R svnuser:svnsvc "${repo_dir}"
  chmod -R u+rwX,go-rwx "${repo_dir}/conf" || true
}

# 初回起動時に指定のリポジトリを作成
IFS=',' read -ra repos <<< "${INIT_REPOS}"
for r in "${repos[@]}"; do
  r_trim="$(echo "$r" | xargs)"
  [ -n "$r_trim" ] && create_repo "$r_trim"
done

# ルートの権限確認
chown -R svnuser:svnsvc /var/svn/repos || true

# ▼ ここを1行に統一（root→非特権で実行）
exec su-exec svnuser:svnsvc /usr/bin/svnserve -d --foreground -r /var/svn/repos