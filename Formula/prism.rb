class Prism < Formula
  desc "Route local AI traffic through Teleport-managed LLM gateways"
  homepage "https://github.com/webvictim/prism"
  url "https://github.com/webvictim/prism/archive/refs/tags/v1.2.2.tar.gz"
  sha256 "1aa67be3e7357376dbf8855e0d582b895eee7d8e35cd41d2540b18416c2af36b"
  license "Apache-2.0"
  head "https://github.com/webvictim/prism.git", branch: "main"

  depends_on "go" => :build

  def install
    ldflags = "-s -w -X main.version=#{version}"
    system "go", "build", *std_go_args(ldflags: ldflags, output: bin/"prism"), "./cmd/prism"
  end

  def caveats
    <<~EOS
      New in 1.2.2: sessions recorded in a beam keep working when your
      Teleport login expires, instead of getting 502 errors, and you're
      warned up to an hour before it does.

      New in 1.2.1: statusline shows the tenant's quota only in Claude Code
      sessions through prism ("prism claude", or a shell that ran
      "prism env"); the others show your claude.ai limits again. For every
      session, run "prism setup statusline --all-sessions".

      New in 1.2: a circuit breaker. When requests the gateway refuses
      (each charged its whole max_tokens) add up to 500k output tokens
      within 10 minutes, prism stops sending inference and says why,
      until "prism breaker reset". Also fixes Claude Code 2.1.352+ having
      every request refused once and charged for it.

      New in 1.1.1: "prism doctor" warns when the daemon still runs an
      older version, or when prism and prism-rc are both installed.

      New in 1.1: in tsh mode, a lapsed Teleport login no longer opens
      your browser by surprise. prism stops its tunnels, and your agent
      shows a login link (or run "prism login"). Set
      "prism config set auto_login true" to have prism open the browser
      and hold the request instead.

      A service installed with "prism install" restarts into this version
      by itself; otherwise run "prism down && prism up".
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/prism version")
  end
end
