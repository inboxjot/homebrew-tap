class Inboxjot < Formula
  desc "Command-line interface for the Inboxjot email API"
  homepage "https://inboxjot.com/docs/cli"
  version "0.6.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@inboxjot/cli-darwin-arm64/-/cli-darwin-arm64-0.6.0.tgz"
      sha256 "968393c718849ad58ec9131952bc397af4a62ff60308a293baf9c1ed644139b9"
    end
    on_intel do
      url "https://registry.npmjs.org/@inboxjot/cli-darwin-x64/-/cli-darwin-x64-0.6.0.tgz"
      sha256 "24ea22be5c4062e77d36f06d8583f23de6954104a0bdc37ec6193952ed1ce998"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@inboxjot/cli-linux-arm64/-/cli-linux-arm64-0.6.0.tgz"
      sha256 "61e62e4895d484800ab1e19756b9b930a3d14a31d666d1a01e3f116e36cfa796"
    end
    on_intel do
      url "https://registry.npmjs.org/@inboxjot/cli-linux-x64/-/cli-linux-x64-0.6.0.tgz"
      sha256 "2c48cb36ed8b27ec13e8ae8813f1e9c48a27d5d742c24361d14bc78d60014d56"
    end
  end

  def install
    bin.install "bin/inboxjot"
    bin.install_symlink "inboxjot" => "ij"
    generate_completions_from_executable(bin/"inboxjot", "completion")
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inboxjot --version")
  end
end
