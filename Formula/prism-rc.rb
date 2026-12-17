class PrismRc < Formula
  desc "Route local AI traffic through Teleport-managed LLM gateways (all releases)"
  homepage "https://github.com/webvictim/prism"
  url "https://github.com/webvictim/prism/archive/refs/tags/v1.1.0.tar.gz"
  version "1.1.0"
  sha256 "600b2857348450cd7f644e7b66903d90e7475b3afb2477de3416d6121234b5f9"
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

      New in 1.1: in tsh mode, a lapsed Teleport login no longer opens
      your browser by surprise. prism stops its tunnels, and your agent
      shows a login link (or run "prism login"). Set
      "prism config set auto_login true" to have prism open the browser
      and hold the request instead.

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
