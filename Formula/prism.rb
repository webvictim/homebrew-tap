class Prism < Formula
  desc "Route local AI traffic through Teleport-managed LLM gateways"
  homepage "https://github.com/webvictim/prism"
  url "https://github.com/webvictim/prism/archive/refs/tags/v0.6.1.tar.gz"
  sha256 "2ada31abff181f436da130b3b9dcebbf660871793924d8ca09ced5fc6b89301f"
  license "Apache-2.0"
  head "https://github.com/webvictim/prism.git", branch: "main"

  depends_on "go" => :build

  def install
    ldflags = "-s -w -X main.version=#{version}"
    system "go", "build", *std_go_args(ldflags: ldflags, output: bin/"prism"), "./cmd/prism"
  end

  def caveats
    <<~EOS
      New in 0.6.1: fixes from an audit of prism, and "prism tbot label".

      On a machine set up for tbot, run "prism tbot label" once, so a
      reset on another machine with the same short hostname can't delete
      this one's bot. "prism doctor" reminds you until it's done.

      A service installed with "prism install" on 0.6.0 restarts into
      this version by itself; otherwise run "prism down && prism up".
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/prism version")
  end
end
