class Inboxjot < Formula
  desc "Command-line interface for the Inboxjot email API"
  homepage "https://inboxjot.com/docs/cli"
  version "0.2.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@inboxjot/cli-darwin-arm64/-/cli-darwin-arm64-0.2.2.tgz"
      sha256 "3db6b4304ad3aa62d62d9cb308815a96f0c72fe26168f06ef47c527a7756cf3b"
    end
    on_intel do
      url "https://registry.npmjs.org/@inboxjot/cli-darwin-x64/-/cli-darwin-x64-0.2.2.tgz"
      sha256 "236eab5e0fe1b14bd5fd4fce2f04cb634141fbde639e86fc54f640061d7137e2"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@inboxjot/cli-linux-arm64/-/cli-linux-arm64-0.2.2.tgz"
      sha256 "f71f6e80495e499346e58537fac5e2c673b8b2208eb47723297f7c40425a4dd2"
    end
    on_intel do
      url "https://registry.npmjs.org/@inboxjot/cli-linux-x64/-/cli-linux-x64-0.2.2.tgz"
      sha256 "87b867bff489d62e47167a8351edb6f7e799f37435ff10dc572f1475f044ebfe"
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
