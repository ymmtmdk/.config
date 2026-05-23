# Kimbie Light Theme for Antigravity IDE / VS Code

Kimbie Dark テーマを参考に作成された、明るいカラーパレットのテーマ拡張機能です。

## インストール手順

このリポジトリのテーマをエディタに認識させるには、エディタの拡張機能ディレクトリから本リポジトリへのシンボリックリンクを作成します。

使用しているエディタの環境に合わせて、ターミナルで以下のコマンドを実行してください。

### 1. Antigravity IDE (推奨)
```bash
# 古いリンクがある場合は削除
rm -rf ~/.antigravity-ide/extensions/custom.theme-kimbie-light-1.0.0

# シンボリックリンクを作成
ln -s "/Users/ymmtmdk/code/theme-kimbie-light" ~/.antigravity-ide/extensions/custom.theme-kimbie-light-1.0.0
```

### 2. Antigravity (旧バージョン等)
```bash
rm -rf ~/.antigravity/extensions/custom.theme-kimbie-light-1.0.0
ln -s "/Users/ymmtmdk/code/theme-kimbie-light" ~/.antigravity/extensions/custom.theme-kimbie-light-1.0.0
```

### 3. VS Code
```bash
mkdir -p ~/.vscode/extensions
rm -rf ~/.vscode/extensions/custom.theme-kimbie-light-1.0.0
ln -s "/Users/ymmtmdk/code/theme-kimbie-light" ~/.vscode/extensions/custom.theme-kimbie-light-1.0.0
```

---

## 設定手順

シンボリックリンクを作成した後、以下の手順でテーマを有効にします。

### 方法 A: エディタのUIから設定する
1. エディタ上で `F1` キー（または `Cmd+Shift+P`）を押し、**`Developer: Reload Window`** を選択・実行してエディタを再読み込みします。（あるいはエディタ自体を再起動します）
2. `Cmd+K` -> `Cmd+T`（または設定メニューの「カラーテーマ」）を開きます。
3. リストから **`Kimbie Light`** を選択します。

### 方法 B: 設定ファイル (`settings.json`) を直接書き換える
エディタの設定ファイル（`settings.json`）を開き、以下の項目を追加・編集します。

* **Antigravity IDE の設定ファイルパス**:  
  `~/Library/Application Support/Antigravity IDE/User/settings.json`

```json
{
    "workbench.colorTheme": "Kimbie Light"
}
```

設定後にエディタを再起動または再読み込み（Reload Window）すると適用されます。
