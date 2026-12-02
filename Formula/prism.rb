class Prism < Formula
  desc "Route local AI traffic through Teleport-managed LLM gateways"
  homepage "https://github.com/webvictim/prism"
  url "https://github.com/webvictim/prism/archive/refs/tags/v0.6.0.tar.gz"
  sha256 "6efaed609196a56e60f758a1632dee95b43a707c40ad5894577ae78d79413867"
  license "Apache-2.0"
  head "https://github.com/webvictim/prism.git", branch: "main"

  depends_on "go" => :build

  def install
    ldflags = "-s -w -X main.version=#{version}"
    system "go", "build", *std_go_args(ldflags: ldflags, output: bin/"prism"), "./cmd/prism"
  end

  def caveats
    <<~EOS
      New in 0.6.0: Claude runs at the effort your client asks for
      ("prism config set anthropic_max_effort medium" caps it), Kimi
      and GLM think in Pi, and Pi lists only the models the cluster
      serves.

      A service installed with "prism install" now restarts into an
      upgrade by itself. This upgrade still needs
      "prism down && prism up" once.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/prism version")
  end
end
