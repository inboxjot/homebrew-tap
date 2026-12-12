class Inboxjot < Formula
  desc "Command-line interface for the Inboxjot email API"
  homepage "https://inboxjot.com/docs/cli"
  version "0.3.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@inboxjot/cli-darwin-arm64/-/cli-darwin-arm64-0.3.1.tgz"
      sha256 "6e5e1d5dd9ec16184e3e88562786262f33a7bb6988b7b1502521c2ba54d8732c"
    end
    on_intel do
      url "https://registry.npmjs.org/@inboxjot/cli-darwin-x64/-/cli-darwin-x64-0.3.1.tgz"
      sha256 "3606129806865573fef0da6d609e6537fcc390655e3214a46199e535c7c597db"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@inboxjot/cli-linux-arm64/-/cli-linux-arm64-0.3.1.tgz"
      sha256 "0a55c493b90aa8755e9f92e1d5ab499f6bc57688586a0768c433ea078c27f646"
    end
    on_intel do
      url "https://registry.npmjs.org/@inboxjot/cli-linux-x64/-/cli-linux-x64-0.3.1.tgz"
      sha256 "e57f5f7b2ac82668c20cae76f88735e65164de1d53b5fd779ff8119f5580180b"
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
