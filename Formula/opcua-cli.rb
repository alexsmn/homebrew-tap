class OpcuaCli < Formula
  desc "Command-line OPC UA client to browse, read, write and watch values"
  homepage "https://github.com/alexsmn/opcua-cli"
  license "MIT"

  on_macos do
    url "https://github.com/alexsmn/opcua-cli/releases/download/v0.2.0/opcua-cli-macos-arm64.tar.gz"
    sha256 "9cdc8acb1f59e51fbb18b9ece29b1ecb77e96681887f6bf813021edcfa7c852a"

    depends_on arch: :arm64
    depends_on macos: :sequoia
  end

  on_linux do
    url "https://github.com/alexsmn/opcua-cli/releases/download/v0.2.0/opcua-cli-linux-x64.tar.gz"
    sha256 "e0e4cca8a0aa6f3baab5490ab4a2b40953a4014b2eb7127c0657a7a5b7745714"

    depends_on arch: :x86_64
  end

  def install
    bin.install "bin/opcua-cli"
    doc.install "README.md"
    prefix.install "THIRD_PARTY_LICENSES"
  end

  test do
    assert_match "opcua-cli #{version}", shell_output("#{bin}/opcua-cli --version")
  end
end
