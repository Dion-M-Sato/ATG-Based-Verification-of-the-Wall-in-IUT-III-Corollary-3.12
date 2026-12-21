# S00 research environment

Checked on 2026-12-20 (UTC).

## Computing resources and tools

The working directory is the project root containing `RESEARCH_PROTOCOL.md` on the external volume `Transcend_rescue`.

| Item | Result |
| --- | --- |
| OS | macOS 15.4.1 (24E263), Darwin 24.4.0 |
| CPU architecture | arm64 (Darwin RELEASE_ARM64_T8103) |
| Total memory | 16 GiB (`memory_pressure -Q`) |
| Free memory | 37% at the time of the check (`memory_pressure -Q`) |
| Disk | 1.8 TiB total, 1.2 TiB free at the time of the check (`df -h .`) |
| Git | 2.26.2 |
| Rust | 1.100.1 (20ddd0171 2026-11-25) |
| Cargo | 1.100.1 (3acc79c0c 2026-11-05) |
| Python | 3.14.4 |
| Python virtual environment | `.venv/`, Python 3.14.4, pip 26.1 |
| SageMath | Absent from `PATH` |
| elan / Lake | Absent from `PATH` |
| GitHub CLI (gh) | Absent from `PATH` |

A permission error from `sysctl` prevented verification of the CPU model and core count.

## Main commands run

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

Git 2.26.2 did not support `git init -b main`, so initialization used `git init` followed by `git symbolic-ref HEAD refs/heads/main`. The initial local branch was `main`. The Python integer and rational arithmetic test printed `42 1/2` and passed its assertion. It required no additional Python packages.

Sandbox restrictions blocked the first attempts to initialize Git and access the remote repositories. Both operations succeeded after a retry with the necessary permissions. See `research/sources.lock` for the pinned revisions.

## Rust installation and usage

At the user's request, Rust became the primary language for research computations. Version 1.100.1 was selected from the official stable manifest and pinned in `rust-toolchain.toml`. The official Apple Silicon `rustup-init` installer was checked against its published SHA-256 digest, `217d1f3386b158fa54c14e234bf59b060abfb955d511e2603e94ace0467796f8`. The toolchain and Cargo cache reside inside the project. The installation followed the official instructions below.

- [Installing Rustup](https://rust-lang.github.io/rustup/installation/index.html)
- [Downloading the Rustup installer directly](https://rust-lang.github.io/rustup/installation/other.html)

The following command installed the toolchain after verification.

```bash
RUSTUP_HOME="$PWD/.rustup" CARGO_HOME="$PWD/.cargo" ./.rustup-installer/rustup-init -y --profile minimal --no-modify-path --default-host aarch64-apple-darwin --default-toolchain 1.100.1
```

To use Rust, set the environment variables at the project root and check both versions.

```bash
export RUSTUP_HOME="$PWD/.rustup" CARGO_HOME="$PWD/.cargo"
export PATH="$CARGO_HOME/bin:$PATH"
rustc --version
cargo --version
```

The output of `rustc --version` and `cargo --version` matched the versions in the table. The Xcode developer tools path was available. A temporary Cargo project with no dependencies ran the following program with `cargo run --offline --release`.

```rust
fn main() {
    let product = 6_u64.checked_mul(7).expect("integer overflow");
    assert_eq!(product, 42);
    assert_eq!(1_u64.checked_mul(3).unwrap() + 1_u64.checked_mul(6).unwrap(), 9);
    println!("{product}");
}
```

The program printed `42` and exited with status 0. The compiler issued a macOS SDK discovery warning, but the build and execution succeeded. Select Cargo dependencies when the computational code needs them and save `Cargo.lock`.

## Lean requirements

LANA's `lean-toolchain` specifies `leanprover/lean4:v4.32.0`. Its `lake-manifest.json` uses format 1.2.0 and lists 24 package dependencies. S00 deferred installation of elan, Lake, and SageMath, dependency downloads, and the Lean build. The files already available suffice for source inspection in S01.
