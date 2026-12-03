class Prism < Formula
  desc "Route local AI traffic through Teleport-managed LLM gateways"
  homepage "https://github.com/webvictim/prism"
  url "https://github.com/webvictim/prism/archive/refs/tags/v0.6.2.tar.gz"
  sha256 "f327920c85c9f83955afdbf96f91aef2fd12b67a4d9cb2376f69eb2b02d489b8"
  license "Apache-2.0"
  head "https://github.com/webvictim/prism.git", branch: "main"

  depends_on "go" => :build

  def install
    ldflags = "-s -w -X main.version=#{version}"
    system "go", "build", *std_go_args(ldflags: ldflags, output: bin/"prism"), "./cmd/prism"
  end

  def caveats
    <<~EOS
      New in 0.6.2: prism's tctl calls work on a machine that also runs a
      Teleport agent, and "prism doctor" reads the right logs under systemd.

      On a machine set up for tbot, run "prism tbot label" once, so a
      reset on another machine with the same short hostname can't delete
      this one's bot. "prism doctor" reminds you until it's done.

      A service installed with "prism install" restarts into this version
      by itself; otherwise run "prism down && prism up".
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/prism version")
  end
end
