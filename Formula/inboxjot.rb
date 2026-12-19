class Inboxjot < Formula
  desc "Command-line interface for the Inboxjot email API"
  homepage "https://inboxjot.com/docs/cli"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@inboxjot/cli-darwin-arm64/-/cli-darwin-arm64-0.4.0.tgz"
      sha256 "b9ac778740d676977bc3bd1493bed48268c0d3e18887f0f7978589ac2958c61e"
    end
    on_intel do
      url "https://registry.npmjs.org/@inboxjot/cli-darwin-x64/-/cli-darwin-x64-0.4.0.tgz"
      sha256 "486f265dd3ee6845c9ef67f75e61acd805413fc9ca439d281f741037199e0890"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@inboxjot/cli-linux-arm64/-/cli-linux-arm64-0.4.0.tgz"
      sha256 "5c0ac0d9845ab3ded0dc63d658c2b53c6b3d1c835d12935fdc38e2b1fd893ae1"
    end
    on_intel do
      url "https://registry.npmjs.org/@inboxjot/cli-linux-x64/-/cli-linux-x64-0.4.0.tgz"
      sha256 "9e3a449a6bb9822b7d04fa41848c95c65c3c13d885ea6f9463a35ce384eef346"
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
