class Prism < Formula
  desc "Route local AI traffic through Teleport-managed LLM gateways"
  homepage "https://github.com/webvictim/prism"
  url "https://github.com/webvictim/prism/archive/refs/tags/v1.1.1.tar.gz"
  sha256 "5f7ad936629b4884e1e02284b0a68409c4ce76e51dc8ef59d8468591dc78f61b"
  license "Apache-2.0"
  head "https://github.com/webvictim/prism.git", branch: "main"

  depends_on "go" => :build

  def install
    ldflags = "-s -w -X main.version=#{version}"
    system "go", "build", *std_go_args(ldflags: ldflags, output: bin/"prism"), "./cmd/prism"
  end

  def caveats
    <<~EOS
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
