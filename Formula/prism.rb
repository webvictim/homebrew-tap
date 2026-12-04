class Prism < Formula
  desc "Route local AI traffic through Teleport-managed LLM gateways"
  homepage "https://github.com/webvictim/prism"
  url "https://github.com/webvictim/prism/archive/refs/tags/v0.6.3.tar.gz"
  sha256 "c083a5ddd4d4ef5d54024b8551c49acaa665a81178d651ec206e35c93f25fd71"
  license "Apache-2.0"
  head "https://github.com/webvictim/prism.git", branch: "main"

  depends_on "go" => :build

  def install
    ldflags = "-s -w -X main.version=#{version}"
    system "go", "build", *std_go_args(ldflags: ldflags, output: bin/"prism"), "./cmd/prism"
  end

  def caveats
    <<~EOS
      New in 0.6.3: the quota is read every 2 minutes even while idle,
      forward-proxy mode no longer loses a connection's first bytes, and
      cache reads are counted for chat/completions requests.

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
