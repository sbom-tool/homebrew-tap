class SbomTools < Formula
  desc "Semantic SBOM diff and analysis tool"
  homepage "https://github.com/sbom-tool/sbom-tools"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/sbom-tool/sbom-tools/releases/download/v0.5.0/sbom-tools-macos-aarch64.tar.gz"
      sha256 "940175fe42b6a2d9dba4ba0a3bda6049158e61bee94422405b4eac10e6d67c21"
    end

    on_intel do
      url "https://github.com/sbom-tool/sbom-tools/releases/download/v0.5.0/sbom-tools-macos-x86_64.tar.gz"
      sha256 "47989604a76b3e983ee5f7079a710189d4c75584542b0d08ea690c1ed4f7a8c9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/sbom-tool/sbom-tools/releases/download/v0.5.0/sbom-tools-linux-aarch64.tar.gz"
      sha256 "0878a4537abc0ba126c36cabf5ec266e732d8dc8965442781474066a42286611"
    end

    on_intel do
      url "https://github.com/sbom-tool/sbom-tools/releases/download/v0.5.0/sbom-tools-linux-x86_64.tar.gz"
      sha256 "dfaae7caa11f2b7002845d1b5540e5aa306ffa7ebb754bf2c118312105e56e52"
    end
  end

  def install
    bin.install "sbom-tools"
    generate_completions_from_executable(bin/"sbom-tools", "completions")
    (man1/"sbom-tools.1").write Utils.safe_popen_read(bin/"sbom-tools", "man")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/sbom-tools --version")

    # Verify it can parse a minimal CycloneDX SBOM
    (testpath/"test.cdx.json").write <<~JSON
      {
        "bomFormat": "CycloneDX",
        "specVersion": "1.4",
        "version": 1,
        "components": []
      }
    JSON
    output = shell_output("#{bin}/sbom-tools view #{testpath}/test.cdx.json --output summary")
    assert_match "CycloneDX", output
  end
end
