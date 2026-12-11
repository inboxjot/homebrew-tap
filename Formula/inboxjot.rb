class Inboxjot < Formula
  desc "Command-line interface for the Inboxjot email API"
  homepage "https://inboxjot.com/docs/cli"
  version "0.3.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@inboxjot/cli-darwin-arm64/-/cli-darwin-arm64-0.3.0.tgz"
      sha256 "869b23b88b174c1ace09184248077d62e78e6926f1c067c68a981ba9e48166c0"
    end
    on_intel do
      url "https://registry.npmjs.org/@inboxjot/cli-darwin-x64/-/cli-darwin-x64-0.3.0.tgz"
      sha256 "e33626eb1b8e786ee51aa8fbc47ec35c824671697c9d82b37e1c569be287cee8"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@inboxjot/cli-linux-arm64/-/cli-linux-arm64-0.3.0.tgz"
      sha256 "528bc6f8cbadddd9136cd57496dc9567621044db4bf506f475fefcd426589c24"
    end
    on_intel do
      url "https://registry.npmjs.org/@inboxjot/cli-linux-x64/-/cli-linux-x64-0.3.0.tgz"
      sha256 "83eebd718e484cb528a21708f6567b1ac4e345aec35b531ab798c7976a1b74be"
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
