class Utlx < Formula
  desc "Format-agnostic transformation language for XML, JSON, CSV and YAML"
  homepage "https://github.com/grauwen/utl-x"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/grauwen/utl-x/releases/download/v1.4.5/utlx-macos-arm64"
      sha256 "5aaf6f562e0cde212cb58748c4ca442c42ad1d4151ef24da06a82a598380b404"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/grauwen/utl-x/releases/download/v1.4.5/utlx-linux-x64"
      sha256 "65b1caf4d1d70c3e50ea21a111690350801d42a230eab8a2a1a2f1f4171f986f"
    end
  end

  def install
    bin.install (OS.mac? ? "utlx-macos-arm64" : "utlx-linux-x64") => "utlx"
  end

  test do
    assert_match "UTL-X CLI v#{version}", shell_output("#{bin}/utlx --version")
  end
end
