class PrismRc < Formula
  desc "Route local AI traffic through Teleport-managed LLM gateways (all releases)"
  homepage "https://github.com/webvictim/prism"
  url "https://github.com/webvictim/prism/archive/refs/tags/v1.2.3.tar.gz"
  version "1.2.3"
  sha256 "ad2b501ef54cad9bb73d154917ac3a4efe967600967ab85b0d58974ca1f4ddbe"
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

      New in 1.2.3: "prism login" renews a Teleport login that hasn't
      expired yet, as the warning before it expires tells you to.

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
