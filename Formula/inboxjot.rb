class Inboxjot < Formula
  desc "Command-line interface for the Inboxjot email API"
  homepage "https://inboxjot.com/docs/cli"
  version "0.4.2"
  license "MIT"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@inboxjot/cli-darwin-arm64/-/cli-darwin-arm64-0.4.2.tgz"
      sha256 "0e3eff7fb2cbebe24425a2f66da08a16572cecc10ff6cfd87c664b2cb72ced11"
    end
    on_intel do
      url "https://registry.npmjs.org/@inboxjot/cli-darwin-x64/-/cli-darwin-x64-0.4.2.tgz"
      sha256 "ff51e6c76ba2d1b4ee6ec0aeeef3ed800ccd6226818e871485b221756d5b89cc"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@inboxjot/cli-linux-arm64/-/cli-linux-arm64-0.4.2.tgz"
      sha256 "c3b5b51a10d21373a865e4e9263c076489da38a76289818c994d18b3da11a879"
    end
    on_intel do
      url "https://registry.npmjs.org/@inboxjot/cli-linux-x64/-/cli-linux-x64-0.4.2.tgz"
      sha256 "a1f948ca7a9c500aae55a3c00c8ed7cfb9da56ab2b8f50d51b58a3144a9a0930"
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
