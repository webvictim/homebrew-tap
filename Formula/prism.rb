class Prism < Formula
  desc "Route local AI traffic through Teleport-managed LLM gateways"
  homepage "https://github.com/webvictim/prism"
  url "https://github.com/webvictim/prism/archive/refs/tags/v1.0.0.tar.gz"
  sha256 "0c3c76e9b3d4c05166d8d593e56cd7466382988e528762af1065d31057b4516b"
  license "Apache-2.0"
  head "https://github.com/webvictim/prism.git", branch: "main"

  depends_on "go" => :build

  def install
    ldflags = "-s -w -X main.version=#{version}"
    system "go", "build", *std_go_args(ldflags: ldflags, output: bin/"prism"), "./cmd/prism"
  end

  def caveats
    <<~EOS
      New in 1.0: prism can record your agent sessions in Teleport
      Beams. It is off until you switch it on, so upgrading changes nothing
      about where your inference goes. To switch it on, run
      "prism move <cluster>" (to the central Beams tenant) or
      "prism setup beams" (the cluster prism already uses).

      Also fixed: Pi showing none of prism's models after its catalog
      refreshed, Pi on Claude models after a tool is enabled mid-session,
      and tsh mode failing with "invalid session" after a new login.

      A service installed with "prism install" restarts into this version
      by itself; otherwise run "prism down && prism up".
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/prism version")
  end
end
