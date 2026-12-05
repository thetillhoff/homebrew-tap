class Webscan < Formula
  desc "Verifies web things"
  homepage "https://github.com/thetillhoff/webscan"
  license "MIT"
  version "v5.4.70"

  on_macos do
    on_arm do
      url "#{homepage}/releases/download/#{version}/webscan_darwin_arm64"
      sha256 "62e316b2113c1a971d302e023777c5755e600ccb8198229e780b4489380f5830"
    end

    on_intel do
      url "#{homepage}/releases/download/#{version}/webscan_darwin_amd64"
      sha256 "9c232af69081d6a64e74d8ccedcbb699e69581162ec9b4587c4c3cafbca4b6ad"
    end
  end

  on_linux do
    on_arm do
      url "#{homepage}/releases/download/#{version}/webscan_linux_arm64"
      sha256 "e7b9d5e96b25f40b865dde84cd9d244e8e23d9c14e85a34970de6fcde38d1d0e"
    end

    on_intel do
      url "#{homepage}/releases/download/#{version}/webscan_linux_amd64"
      sha256 "7049d33d1db4676ad1da22a9fee689b416eadbb1aeb4ebe79c3cfa7e592a876f"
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
