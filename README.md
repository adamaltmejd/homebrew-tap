# adamaltmejd/homebrew-tap

A shared Homebrew tap: formulas for several projects live side by side in `Formula/`.

```sh
brew install adamaltmejd/tap/<formula>
```

or `brew tap adamaltmejd/tap`, then `brew install <formula>`. `brew upgrade` moves a
formula to its newest release.

## regkit

The local tools of the [Register Research Toolkit](https://github.com/adamaltmejd/registry-research-toolkit)
(<https://regkit.se>), for macOS on Apple silicon and Linux (arm64 and x86_64):

```sh
brew install adamaltmejd/tap/regkit
```

installs

- `reg-mock`: mock register data from a project's `project_data.json`;
- `reg-run`: the runner for register research pipelines on private data servers;
- `reg-export-gate`: the export gate a pipeline's results pass before they leave the
  server (it carries its own version, which changes only when the gate does).

Each toolkit release rewrites `Formula/regkit.rb` from the release's `SHA256SUMS`
(`scripts/homebrew-formula.sh` in the toolkit repository) and touches no other file
here; do not edit it by hand.

## pinfold

[pinfold](https://github.com/adamaltmejd/pinfold) runs coding agents inside isolated
Linux micro-VMs on Apple silicon Macs (macOS 26+):

```sh
brew install adamaltmejd/tap/pinfold
```
