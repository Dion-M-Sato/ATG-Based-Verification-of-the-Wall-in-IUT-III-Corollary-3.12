# S00 研究環境

確認日 2026-12-20（UTC）

## 計算資源とツール

作業ディレクトリは `RESEARCH_PROTOCOL.md` のあるプロジェクトルート（外部ボリューム `Transcend_rescue` 上）とする。

| 項目 | 確認結果 |
| --- | --- |
| OS | macOS 15.4.1（24E263）、Darwin 24.4.0 |
| CPUアーキテクチャ | arm64（Darwin RELEASE_ARM64_T8103） |
| 総メモリ | 16 GiB（`memory_pressure -Q`） |
| メモリ空き割合 | 確認時37%（`memory_pressure -Q`） |
| ディスク | 容量1.8 TiB、確認時空き1.2 TiB（`df -h .`） |
| Git | 2.26.2 |
| Rust | 1.100.1（20ddd0171 2026-11-25） |
| Cargo | 1.100.1（3acc79c0c 2026-11-05） |
| Python | 3.14.4 |
| Python仮想環境 | `.venv/`、Python 3.14.4、pip 26.1 |
| SageMath | `PATH` 上に見つからない |
| elan / Lake | `PATH` 上に見つからない |
| GitHub CLI（gh） | `PATH` 上に見つからない |

CPUのモデル名・コア数は、`sysctl` が権限エラーとなったため確認できなかった。

## 実行した主なコマンド

```bash
pwd
uname -a
sw_vers
vm_stat
memory_pressure -Q
df -h .
git --version
python3 --version
command -v sage
command -v elan
command -v lake
command -v gh
git init
git symbolic-ref HEAD refs/heads/main
python3 -m venv .venv
.venv/bin/python --version
.venv/bin/python -m pip --version
.venv/bin/python -c 'from fractions import Fraction; assert sum(range(1, 5)) == 10; print(6*7, Fraction(1, 3) + Fraction(1, 6))'
```

`git init -b main` は Git 2.26.2 で未対応だったため、`git init` の後に `git symbolic-ref HEAD refs/heads/main` を実行した。ローカルの初期ブランチは `main`。Pythonの整数・有理数計算の出力は `42 1/2` で、アサーションも成功した。追加のPythonパッケージの導入は不要だった。

初回のGit初期化と外部Gitアクセスはサンドボックスの制約により失敗した。権限のある実行でローカルGit初期化、参照リポジトリの取得を再試行した。参照版の詳細は `research/sources.lock` に記す。

## Rustの導入と利用方法

ユーザーの指定を受け、研究計算の主言語をRustに変更した。公式安定版マニフェストから1.100.1を選び、`rust-toolchain.toml` で固定した。Apple Silicon向けの公式 `rustup-init` とSHA-256を取得して照合した。インストーラーのSHA-256は `217d1f3386b158fa54c14e234bf59b060abfb955d511e2603e94ace0467796f8`。ツールチェーンとCargoのキャッシュをプロジェクト内に置いた。公式手順は次の資料を参照した。

- [Rustupの導入方法](https://rust-lang.github.io/rustup/installation/index.html)
- [Rustupインストーラーの直接取得](https://rust-lang.github.io/rustup/installation/other.html)

取得・照合後に実行した導入コマンド。

```bash
RUSTUP_HOME="$PWD/.rustup" CARGO_HOME="$PWD/.cargo" ./.rustup-installer/rustup-init -y --profile minimal --no-modify-path --default-host aarch64-apple-darwin --default-toolchain 1.100.1
```

今後はプロジェクトルートで次の環境変数を設定してRustを利用する。

```bash
export RUSTUP_HOME="$PWD/.rustup" CARGO_HOME="$PWD/.cargo"
export PATH="$CARGO_HOME/bin:$PATH"
rustc --version
cargo --version
```

`rustc --version` と `cargo --version` の出力が上表のバージョンと一致した。Xcodeの開発ツールのパスは取得できた。一時ディレクトリに依存のないCargoプロジェクトを作成し、次のプログラムを `cargo run --offline --release` で実行した。

```rust
fn main() {
    let product = 6_u64.checked_mul(7).expect("integer overflow");
    assert_eq!(product, 42);
    assert_eq!(1_u64.checked_mul(3).unwrap() + 1_u64.checked_mul(6).unwrap(), 9);
    println!("{product}");
}
```

出力は `42`、終了コードは0であった。コンパイル時にmacOS SDKの探索で警告が出たが、ビルドと実行は成功した。計算コードが必要になった段階でCargoの依存を選定し、`Cargo.lock` を保存する。

## Leanの利用条件

LANAの `lean-toolchain` は `leanprover/lean4:v4.32.0`。`lake-manifest.json` の形式は1.2.0で、24件のパッケージ依存が記録されている。S00ではelan、Lake、SageMathの導入、依存取得、Leanのビルドを保留する。S01のソース読解は取得したファイルで行える。
