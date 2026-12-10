class Beamup < Formula
  desc "Bidirectional real-time file sync for Teleport Beams"
  homepage "https://github.com/webvictim/beamup"
  license "Apache-2.0"

  version "0.2.5"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/webvictim/beamup/releases/download/v#{version}/beamup-darwin-arm64"
      sha256 "038ddade7f9dbd37cfaebe3b8be0dfca53a8239f6223192f2b48d018cd5e937d"
    else
      url "https://github.com/webvictim/beamup/releases/download/v#{version}/beamup-darwin-amd64"
      sha256 "70c610be01308dd088a0bab2dab2698e5882f5883490e20c3d23a0733b77b1af"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/webvictim/beamup/releases/download/v#{version}/beamup-linux-arm64"
      sha256 "2e3ce40e1b4fe0dd25f371a47d4a5cd2fec3a95fe8318b0d02241e9cd4630ff7"
    else
      url "https://github.com/webvictim/beamup/releases/download/v#{version}/beamup-linux-amd64"
      sha256 "4fb98b89bbcc18b6193d87783942a3040d5d8cd7a6426f6bbfc1b699a1d2132d"
    end
  end

  def install
    binary = Dir["beamup-*"].first || "beamup"
    bin.install binary => "beamup"
  end

  test do
    assert_match "beamup", shell_output("#{bin}/beamup --help")
  end
end
