class Inboxjot < Formula
  desc "Command-line interface for the Inboxjot email API"
  homepage "https://inboxjot.com/docs/cli"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@inboxjot/cli-darwin-arm64/-/cli-darwin-arm64-0.5.0.tgz"
      sha256 "0207e09ba7e7729248e2f6d7682c5991dd0b236f574f73a7f49808e75073aabb"
    end
    on_intel do
      url "https://registry.npmjs.org/@inboxjot/cli-darwin-x64/-/cli-darwin-x64-0.5.0.tgz"
      sha256 "bb90c5cc5c2bb53791fd8bf1eafd1ec43f438914316d96cd642d01f0d84d71c8"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@inboxjot/cli-linux-arm64/-/cli-linux-arm64-0.5.0.tgz"
      sha256 "7069d23ce9c8b32e515250985e2b65c2ad3737eecf52bff309e382fc5a89faa0"
    end
    on_intel do
      url "https://registry.npmjs.org/@inboxjot/cli-linux-x64/-/cli-linux-x64-0.5.0.tgz"
      sha256 "ab65d07bdd5e61bd7236b96399410fae93cf532f7294deb17d277644541653cc"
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
