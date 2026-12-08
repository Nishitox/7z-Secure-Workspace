# 7z Secure Workspace

[English](README.md) | 日本語

パスワード付きの `.7z` アーカイブを、VS Code のワークスペースとして開ける拡張機能です。エクスプローラーで中身を確認し、メモやプロジェクトのファイルを編集して、元のアーカイブに保存できます。

**動作環境** · Windows x64 · VS Code 1.136.1 以降

[VS Code Marketplace からインストール](https://marketplace.visualstudio.com/items?itemName=Nishitox.7z-secure-workspace) · [VSIX をダウンロード](https://github.com/Nishitox/7z-Secure-Workspace/releases)

![VS Code でサンプルアーカイブを開いた画面。左のエクスプローラーにファイル一覧、右の専用エディターに notes.md が表示されている](media/readme/secure-editor.png)

## はじめて使うとき

1. **拡張機能をインストールする。** `Ctrl+Shift+X` で拡張機能ビューを開き、**7z Secure Workspace** を検索して **インストール** を選びます。ダウンロードした VSIX を使う場合は、拡張機能ビューの **… → VSIX からのインストール…** を選びます。
2. **アーカイブを開く。** アクティビティバーの **7z Secure** から **Open Encrypted Archive** を選びます。PC 上の `.7z` ファイルを選びます。コマンドパレット（`Ctrl+Shift+P`）の `7z Secure: Open Encrypted Archive` でも開けます。VS Code で `.7z` を直接開く方法もあります。[`.7z` を直接開く](#7z-を直接開く)

   ![アクティビティバーの 7z Secure アイコンと、Archive ビューの Open Encrypted Archive ボタン](media/readme/open-archive.png)

3. **モードを選ぶ。** メモなどのテキストを編集するなら **Secure Virtual**、普段の VS Code エディターを使うなら **Standard Virtual**、Git や外部ツールを使うなら **Materialized** を選びます。その後、アーカイブのパスワードを入力します。
4. **編集して保存する。** エクスプローラーからファイルを開き、編集したら `Ctrl+S` で保存します。Virtual の2モードではアーカイブに保存されます。Materialized では一時作業フォルダーに保存され、その変更がアーカイブへ自動で同期されます。すぐに同期したい場合は **7z Secure** ビューの **Sync Materialized Now** を選びます。
5. **アーカイブを閉じる。** **7z Secure** ビューの **Close Encrypted Archive** を選びます。Materialized では、**VS Code の × を押す前に Sync and Close まで実行します**。

配布パッケージにはネイティブブリッジと `7z.dll` が同梱されているため、インストール後すぐに使えます。ターミナルからインストールする場合は `code --install-extension Nishitox.7z-secure-workspace` を実行します。

## .7z を直接開く

VS Code で `Ctrl+O` を押してローカルの `.7z` を選ぶか、VS Code のエクスプローラーで `.7z` をダブルクリックします。**7z Secure Workspace** が開いたら、モードを選び、アーカイブのパスワードを入力します。

![VS Code のエクスプローラーで report-project.7z を開き、7z Secure Workspace のモード選択画面が表示されている](media/readme/direct-open.png)

別のエディターが開いた場合は、コマンドパレット（`Ctrl+Shift+P`）で **View: Reopen Editor With…** を実行し、**7z Secure Workspace** を選びます。

## モードを選ぶ

![アーカイブを開くときのモード選択画面。Secure Virtual、Standard Virtual、Materialized の3項目が並んでいる](media/readme/session-modes.png)

| モード | 向いている操作 | 編集時のファイルの扱い |
| --- | --- | --- |
| **Secure Virtual** | テキストを読み書きし、他の VS Code 拡張機能から復号した内容にアクセスされる機会を抑える | 専用の Secure Text Editor を使い、エディターのバックアップも暗号化します |
| **Standard Virtual** | 通常の VS Code テキストエディターや、仮想ワークスペースに対応した拡張機能を使う | 仮想ワークスペースで編集します。復号したテキストにアクセスできる VS Code の機能や拡張機能の範囲が広がります |
| **Materialized** | 実ファイルが必要な Git、ターミナルのコマンド、外部ツールを使う | `%TEMP%` 配下の一時フォルダーに復号したファイルを書き出し、変更を元のアーカイブに自動または手動で同期します |

Virtual の2モードは、通常の操作では復号したアーカイブの内容を意図的にディスクへ書き出しません。操作中はメモリに復号された内容が存在します。クリップボード、ページファイル、プロセスダンプなどに関する保護の範囲は、[セキュリティモデル](docs/SECURITY.md)を参照してください。

### Standard Virtual でコードを編集する

通常の VS Code エディターで、言語に応じたシンタックスハイライトやファイル内検索（`Ctrl+F`）を使えます。

![Standard Virtual で app.js を開いた通常の VS Code エディター。JavaScript の構文が色分けされ、records の検索結果が4件表示されている](media/readme/standard-virtual.png)

### Materialized で Git と実ファイルを使う

アーカイブに `.git` が含まれていれば、VS Code の **ソース管理** で変更や差分を確認できます。`.git` も作業ツリーと一緒に同期されます。

![Materialized の VS Code ソース管理に README.md の変更が表示され、差分エディターに追加行と main ブランチが見えている](media/readme/materialized-git.png)

Windows のエクスプローラーでも、`%TEMP%\7z-secure-workspace-<ランダムな文字列>\` に復号された実ファイルを確認できます。作業中、このフォルダー内のファイルは平文です。

![Windows エクスプローラーの Temp 配下にある作業フォルダー。サンプルの .git、app.js、README.md、report.json が表示されている](media/readme/materialized-explorer.png)

ファイル名を変更すると、アーカイブでは削除と新規追加として同期される場合があります。その際、元の更新日時や Windows 属性が変わることがあります。元の属性を重視する場合は Secure Virtual または Standard Virtual を選んでください。[Materialized の同期と属性の扱い](docs/ARCHITECTURE.md#materialized-content-baseline-and-write-verification)

## アーカイブを閉じる

> [!WARNING]
> **Materialized でウィンドウ右上の × を押すと、平文ファイルが `%TEMP%` に残る場合があります。**
>
> VS Code を終了する前に、**7z Secure → Close Encrypted Archive → Sync and Close** を実行してください。

Materialized では、最終同期に成功すると作業フォルダーを通常のファイル削除で片付けます。同期に失敗したときは、復旧のためフォルダーが残ります。すでに **×** で閉じてフォルダーが残っている場合は、そのフォルダーを VS Code で開き直し、**Sync and Close** まで実行してください。求められたらアーカイブのパスワードを入力します。[終了時の同期と削除の詳細](docs/SECURITY.md#materialized-autosync-and-deletion)

**Secure Virtual / Standard Virtual** は、編集内容を保存した後、**7z Secure → Close Encrypted Archive** または VS Code ウィンドウ右上の **×** で閉じられます。

モードを切り替えるには、アーカイブを閉じてから開き直します。

## Virtual モードで暗号化を切り替える

| 保護したいもの | 操作する場所 |
| --- | --- |
| **個別ファイルの内容** | エクスプローラーでファイルを右クリックし、**7z Secure: Toggle Data Encryption** を選びます。**🔓** は、そのファイルの内容が暗号化されていないことを示します。 |
| アーカイブ内の**ファイル名とフォルダー名** | アクティビティバーの **7z Secure** を開き、**Toggle Header Encryption** を選びます。設定はアーカイブ全体に適用されます。 |

![7z Secure の Archive ビューに表示されている Toggle Header Encryption ボタン](media/readme/header-encryption.png)

Header Encryption をオフにすると、パスワードなしでアーカイブ内の名前を確認できます。現在の状態は VS Code のステータスバーにある **7z Header** に表示されます。

同じアーカイブに、内容を暗号化したファイルと暗号化していないファイルを混在させられます。Virtual モードで既存の空でないファイルを保存すると、そのファイルの暗号化設定を維持します。新しいファイルの内容は既定で暗号化されます。空のファイルには暗号化するデータがありませんが、Header Encryption でファイル名を保護できます。

## ドキュメントとサポート

- [セキュリティモデル](docs/SECURITY.md)と[アーキテクチャ](docs/ARCHITECTURE.md)
- [開発・ビルドガイド](docs/DEVELOPMENT.md)、[回帰テスト](docs/TESTING.md)、[ネイティブブリッジのプロトコル](docs/NATIVE_PROTOCOL.md)、[リリースのパッケージ化](docs/RELEASE.md)
- 再現できる不具合は [GitHub Issues](https://github.com/Nishitox/7z-Secure-Workspace/issues) から報告できます。セキュリティ上の問題は、利用可能であれば GitHub の非公開の脆弱性報告機能を使ってください。報告には実際のパスワード、非公開アーカイブ、機密の平文を添付しないでください。サポートはベストエフォートです。

技術仕様とセキュリティ仕様の正本は英語ドキュメントです。Nishitox が OpenAI GPT-5.6 Sol の開発支援を受けて開発しました。拡張機能のソースは [MIT ライセンス](LICENSE)で提供し、同梱のコンポーネントには[各コンポーネントのライセンス](THIRD_PARTY_NOTICES.md)が適用されます。
