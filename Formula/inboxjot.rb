class Inboxjot < Formula
  desc "Command-line interface for the Inboxjot email API"
  homepage "https://inboxjot.com/docs/cli"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://registry.npmjs.org/@inboxjot/cli-darwin-arm64/-/cli-darwin-arm64-0.2.0.tgz"
      sha256 "15dc6f3616f0130e44ad8ad94903298905eb2c48f2419460d666fd31685e4bbd"
    end
    on_intel do
      url "https://registry.npmjs.org/@inboxjot/cli-darwin-x64/-/cli-darwin-x64-0.2.0.tgz"
      sha256 "9b913c2a46d84922c487b10cefd5dbbcb62a24ae82588a03931ef291bd145012"
    end
  end

  on_linux do
    on_arm do
      url "https://registry.npmjs.org/@inboxjot/cli-linux-arm64/-/cli-linux-arm64-0.2.0.tgz"
      sha256 "7fe8a7550b125003c0d4168d33a62e8ca0bb9a834313b907bff310540e465163"
    end
    on_intel do
      url "https://registry.npmjs.org/@inboxjot/cli-linux-x64/-/cli-linux-x64-0.2.0.tgz"
      sha256 "6e7132cb0dd92f7b80d2f814775b07ff23211a3b5f2e598906675fdf4933a11a"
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
