class Webscan < Formula
  desc "Verifies web things"
  homepage "https://github.com/thetillhoff/webscan"
  license "MIT"
  version "v5.4.72"

  on_macos do
    on_arm do
      url "#{homepage}/releases/download/#{version}/webscan_darwin_arm64"
      sha256 "65af46a444ddaccaaeb9b7c519cf95bd8e34c569d6075bbf9513308a4ca5458f"
    end

    on_intel do
      url "#{homepage}/releases/download/#{version}/webscan_darwin_amd64"
      sha256 "073cbadd1ebd52bdc2e8492c2b3e7c6e5e2f03b0190d72967c7f79e1a1e3f838"
    end
  end

  on_linux do
    on_arm do
      url "#{homepage}/releases/download/#{version}/webscan_linux_arm64"
      sha256 "a558d652e83a94918a7852c79d3ae5c66d7efc97ac2d0e8a2dc9ac41366429f7"
    end

    on_intel do
      url "#{homepage}/releases/download/#{version}/webscan_linux_amd64"
      sha256 "196bec558b82b69342402693061c4db96edbbecf5412b5268cde00b192f8a1f5"
    end
  end

  def install
    # Rename the downloaded file to 'webscan' and install it
    bin.install Dir["webscan_*"].first => "webscan"
  end

  test do
    assert_match "#{version}", shell_output("#{bin}/webscan --version")
  end
end
