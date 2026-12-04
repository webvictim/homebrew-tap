class PrismRc < Formula
  desc "Route local AI traffic through Teleport-managed LLM gateways (all releases)"
  homepage "https://github.com/webvictim/prism"
  url "https://github.com/webvictim/prism/archive/refs/tags/v1.0.0-rc.2.tar.gz"
  version "1.0.0-rc.2"
  sha256 "5630cf6efc88fc17370409f83b766ffb64053b45cd9d233f81bc17a3dfa399f4"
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

      New in 1.0.0-rc.2: "prism up" logs you in for 30 hours rather than
      tsh's 12, and statusline recovers when the prism it ran is gone.

      New in 1.0: prism can record your agent sessions in Teleport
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
