class Utlx < Formula
  desc "Format-agnostic functional transformation language - converts between XML, JSON, CSV, YAML, and more"
  homepage "https://github.com/grauwen/utl-x"
  version "1.4.5"
  license "AGPL-3.0-only"

  on_macos do
    on_arm do
      url "https://github.com/grauwen/utl-x/releases/download/v1.4.5/utlx-macos-arm64"
      sha256 "5aaf6f562e0cde212cb58748c4ca442c42ad1d4151ef24da06a82a598380b404"

      def install
        bin.install "utlx-macos-arm64" => "utlx"
      end
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/grauwen/utl-x/releases/download/v1.4.5/utlx-linux-x64"
      sha256 "65b1caf4d1d70c3e50ea21a111690350801d42a230eab8a2a1a2f1f4171f986f"

      def install
        bin.install "utlx-linux-x64" => "utlx"
      end
    end
  end

  test do
    assert_match "UTL-X CLI v1.4.5", shell_output("#{bin}/utlx --version")
  end
end
