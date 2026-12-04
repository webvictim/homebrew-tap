class PrismRc < Formula
  desc "Route local AI traffic through Teleport-managed LLM gateways (all releases)"
  homepage "https://github.com/webvictim/prism"
  url "https://github.com/webvictim/prism/archive/refs/tags/v1.0.0-rc.1.tar.gz"
  version "1.0.0-rc.1"
  sha256 "e731026b475bb78fefcd0335c06b1e1f443265b9b86e5e8ddb1ba45d6fdf4ed7"
  license "Apache-2.0"
  head "https://github.com/webvictim/prism.git", branch: "main"

  depends_on "go" => :build

  conflicts_with "prism", because: "both install a prism binary"

  def install
    ldflags = "-s -w -X main.version=#{version}"
    system "go", "build", *std_go_args(ldflags: ldflags, output: bin/"prism"), "./cmd/prism"
  end

  def caveats
    <<~EOS
      prism-rc tracks every prism release, release candidates included.

      New in 1.0.0-rc.1: prism can record your agent sessions in Teleport
      Beams. It is off until you switch it on with "prism setup beams", so
      upgrading changes nothing about where your inference goes. A machine
      that recorded under a 1.0 beta with your tsh login keeps recording.
      "prism move <cluster>" moves this machine to another cluster.

      Run "prism down && prism up" once after switching to prism-rc; after
      that, upgrades restart the daemon by themselves.

      To go back to stable:
        brew uninstall prism-rc && brew link prism && prism down && prism up
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/prism version")
  end
end
