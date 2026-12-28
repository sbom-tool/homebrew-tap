# Homebrew Tap for sbom-tools

Homebrew formulae for [sbom-tools](https://github.com/sbom-tool/sbom-tools) — a semantic SBOM diff and analysis tool.

## Installation

```sh
brew install sbom-tool/tap/sbom-tools
```

Homebrew installs cosign-verified pre-built binaries for macOS and Linux (`arm64` and `x86_64`) and verifies each release archive's SHA-256 automatically. To build from source instead, run `cargo install --locked sbom-tools`.

## Upgrading

```sh
brew update
brew upgrade sbom-tools
```

## Verifying pre-built binary downloads

Each release archive on [GitHub Releases](https://github.com/sbom-tool/sbom-tools/releases) is signed with [Sigstore](https://www.sigstore.dev/), covered by a signed `release-manifest.sha256`, and accompanied by a [GitHub build attestation](https://docs.github.com/en/actions/security-for-github-actions/using-artifact-attestations/using-artifact-attestations-to-establish-provenance-for-builds):

```sh
# Verify Sigstore signature (replace version tag)
cosign verify-blob \
  --bundle sbom-tools-macos-aarch64.tar.gz.bundle \
  --certificate-identity 'https://github.com/sbom-tool/sbom-tools/.github/workflows/publish-crates.yml@refs/tags/v0.5.0' \
  --certificate-oidc-issuer https://token.actions.githubusercontent.com \
  sbom-tools-macos-aarch64.tar.gz

# Verify GitHub attestation
gh attestation verify sbom-tools-macos-aarch64.tar.gz \
  --repo sbom-tool/sbom-tools
```

## License

MIT
