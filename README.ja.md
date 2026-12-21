# OSS Safe Release（日本語 README）

[English README](./README.md)

**AI コーディングエージェント（Claude Code / Codex / Gemini CLI）を使って自作ツールを GitHub にオープンソース公開する際、個人情報・機密情報の漏洩を防ぐための軽量 CLI＆共通スキルです。**

---

## 既存ツールとの違い（競合ではなく統合）

**Gitleaks**・**TruffleHog**・**GitHub Secret Scanning** は API キーや認証情報の検出に優れていますが、個人ツールの OSS 公開では次のような「秘密鍵以外の情報漏洩」が頻発します：

- ローカル絶対パス（`/Users/<name>/...`）や個人メールアドレス・Tailscale IP
- シンボリックリンク経由の外部フォルダ混入
- ビルド済みバイナリ内に埋め込まれた個人パス（`strings`）
- スクリーンショットやデモ画像の EXIF / メタデータ
- 過去のプライベートな Git 履歴や実メールアドレスでのコミット

**OSS Safe Release は既存ツールを置き換えるのではなく、Gitleaks / TruffleHog と連携しながら公開前の安全確認を 1 コマンド＆1 スキルに統合します。**

---

## 使い方

```bash
# 公開候補リポジトリの総合監査（機密値は絶対に画面出力せず、ファイル名と行番号のみ報告）
./bin/oss-safe-release audit /path/to/clean-oss-repo

# ビルド済みバイナリ内の個人パス・メアド検査
./bin/oss-safe-release check-binary /path/to/my-binary

# 画像の EXIF・メタデータ検査
./bin/oss-safe-release check-media /path/to/clean-oss-repo

# 公開前チェックリスト自動生成
./bin/oss-safe-release checklist /path/to/clean-oss-repo
```

---

## ライセンス

[MIT License](./LICENSE)
