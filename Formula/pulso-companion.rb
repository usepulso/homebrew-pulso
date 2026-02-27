class PulsoCompanion < Formula
  desc "AI agent companion daemon — connects your computer to Pulso"
  homepage "https://runpulso.com"
  url "https://registry.npmjs.org/@pulso/companion/-/companion-0.4.4.tgz"
  sha256 "016ea34e31c3074b3c46da29d73520164bc4aecf9c30b67b2f0685b12516c03b"
  license "MIT"

  depends_on "node"

  def install
    system "npm", "install", *std_npm_args
    bin.install_symlink Dir["#{libexec}/bin/*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pulso-companion --version")
  end
end
