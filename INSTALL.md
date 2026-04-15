# インストール手順

draw.io MCP サーバーとスキルをグローバルインストールして、すべてのプロジェクトで使用可能にする手順です。

## 目次

- [前提条件](#前提条件)
- [インストール手順](#インストール手順)
- [動作確認](#動作確認)
- [アンインストール](#アンインストール)
- [トラブルシューティング](#トラブルシューティング)

---

## 前提条件

### 必須

- **Claude Code** がインストール済み
- **Node.js** v18 以降がインストール済み
- **Git** がインストール済み

### スキル用（オプション、`.drawio` ファイルのエクスポート機能を使う場合）

- **draw.io Desktop** がインストール済み
  - [公式サイト](https://github.com/jgraph/drawio-desktop/releases)からダウンロード

---

## インストール手順

### 1. リポジトリをクローン

```bash
git clone https://github.com/jgraph/drawio-mcp.git
cd drawio-mcp
```

### 2. 依存関係をインストール

MCP Tool Server の依存関係をインストールします：

```bash
cd mcp-tool-server
npm install
cd ..
```

> **注**: MCP App Server を使う場合は、`mcp-app-server` ディレクトリでも `npm install` を実行してください。

### 3. グローバルインストールを実行

リポジトリのルートディレクトリから、プラットフォームに応じたスクリプトを実行します：

#### macOS / Linux / WSL2

```bash
./install.sh
```

#### Windows (PowerShell)

```powershell
.\install.ps1
```

#### Windows (Git Bash / MSYS2)

```bash
bash install.sh
```

### 4. インストール内容の確認

以下のファイルがインストールされていることを確認します：

```bash
# スキル
ls ~/.claude/skills/drawio/

# MCPプラグイン
ls ~/.claude/plugins/custom/drawio/
```

**期待される出力:**

```
~/.claude/skills/drawio/
├── SKILL.md
└── references/
    └── xml-reference.md

~/.claude/plugins/custom/drawio/
├── .mcp.json
└── .claude-plugin/
    └── plugin.json
```

### 5. settings.json の確認

`~/.claude/settings.json` に以下の設定があることを確認します：

```json
{
  "enableAllProjectMcpServers": true
}
```

この設定がない場合は追加してください。

### 6. Claude Code を再起動

インストール後、Claude Code を完全に再起動してください：

1. Claude Code を終了
2. すべての Claude Code プロセスが終了していることを確認
3. Claude Code を再度起動

---

## 動作確認

### スキルの確認

任意のプロジェクトディレクトリで以下を実行：

```
/drawio create a simple flowchart with start, process, and end nodes
```

期待される動作:
- `.drawio` ファイルが作成される
- draw.io Desktop または draw.io Web でファイルが開く

### MCP ツールの確認

Claude Code で以下のように依頼：

```
Create a Mermaid flowchart and open it in draw.io
```

期待される動作:
- `open_drawio_mermaid` ツールが呼び出される
- ブラウザで draw.io が開き、図が表示される

---

## アンインストール

グローバルインストールを削除する場合：

```bash
# スキルを削除
rm -rf ~/.claude/skills/drawio

# MCPプラグインを削除
rm -rf ~/.claude/plugins/custom/drawio
```

その後、Claude Code を再起動してください。

---

## トラブルシューティング

### スキルが認識されない

**症状**: `/drawio` コマンドが使えない

**解決方法**:
1. スキルファイルが正しい場所にあるか確認
   ```bash
   cat ~/.claude/skills/drawio/SKILL.md
   ```
2. Claude Code を完全に再起動
3. それでも認識されない場合は、Claude Code のバージョンを確認（スキル機能は Claude Code 1.0+ で利用可能）

### MCP ツールが使えない

**症状**: `open_drawio_*` ツールが表示されない

**解決方法**:
1. プラグイン設定が正しいか確認
   ```bash
   cat ~/.claude/plugins/custom/drawio/.mcp.json
   ```
2. `settings.json` に `"enableAllProjectMcpServers": true` があるか確認
3. Node.js のパスが正しいか確認
   ```bash
   which node  # macOS/Linux
   where node  # Windows
   ```
4. Claude Code を再起動

### draw.io CLI が見つからない（スキルのみ）

**症状**: `.drawio.png` などのエクスポートが失敗する

**解決方法**:
1. draw.io Desktop がインストールされているか確認
2. インストールパスが標準の場所にあるか確認:
   - **Windows**: `C:\Program Files\draw.io\draw.io.exe`
   - **macOS**: `/Applications/draw.io.app/Contents/MacOS/draw.io`
   - **Linux**: `drawio` (PATH に含まれているか確認)
3. エクスポート機能を使わず、`.drawio` ファイルのみ作成する場合は draw.io Desktop は不要

### WSL2 で draw.io が開かない

**症状**: WSL2 環境でスキルが動作しない

**解決方法**:
1. Windows 側に draw.io Desktop がインストールされているか確認
2. `/mnt/c/Program Files/draw.io/draw.io.exe` が存在するか確認
3. `wslpath` コマンドが使えるか確認
   ```bash
   wslpath -w ~
   ```

### パスに日本語が含まれる場合

**症状**: インストールスクリプトが失敗する、またはパスが正しく認識されない

**解決方法**:
1. リポジトリを英数字のみのパスにクローンし直す
2. ユーザー名に日本語が含まれる場合は、シンボリックリンクを作成:
   ```bash
   # 例: C:\Users\太郎\drawio-mcp → C:\dev\drawio-mcp
   mklink /D C:\dev\drawio-mcp "C:\Users\太郎\drawio-mcp"
   ```

### "URI malformed" エラー（MCP CSV 使用時）

**症状**: `open_drawio_csv` で "URI malformed" エラーが発生

**解決方法**:
- CSV の style 属性に `%column%` プレースホルダーを使わない
- 代わりに固定の色値を使用
- または Mermaid 形式を使用（推奨）

---

## 開発者向け

### ローカルでの変更を反映

グローバルインストール後、ソースコードを編集した場合：

```bash
# 変更をグローバルインストールに反映
./install.sh  # または install.ps1
```

> **注**: MCP サーバーの変更は、`.mcp.json` が絶対パスを参照しているため、ソースディレクトリで編集すればすぐに反映されます。スキルの変更のみ再インストールが必要です。

### npm での公開インストール（将来）

このパッケージは npm に公開されています：

```bash
# MCP Tool Server のみをインストール
npx @drawio/mcp
```

ただし、**スキルとのグローバル統合には本手順を推奨します**。

---

## サポート

問題が解決しない場合:
- [GitHub Issues](https://github.com/jgraph/drawio-mcp/issues) で報告
- [CLAUDE.md](CLAUDE.md) でツールの詳細仕様を確認
