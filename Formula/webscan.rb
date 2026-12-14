class Webscan < Formula
  desc "Verifies web things"
  homepage "https://github.com/thetillhoff/webscan"
  license "MIT"
  version "v5.4.82"

  on_macos do
    on_arm do
      url "#{homepage}/releases/download/#{version}/webscan_darwin_arm64"
      sha256 "f14887c9c09d9ae664eba95f33f25d2376a233fd97d34fd6c3913e77b6ae8ea3"
    end

    on_intel do
      url "#{homepage}/releases/download/#{version}/webscan_darwin_amd64"
      sha256 "326fe64ab57eb48fa2382b79fa21758f8750f22ea2206fc40450d8c3f895111e"
    end
  end

  on_linux do
    on_arm do
      url "#{homepage}/releases/download/#{version}/webscan_linux_arm64"
      sha256 "30328dbbf31e5c97b3b21ead36c62c1b4c927de506febe1a100286f11df73451"
    end

    on_intel do
      url "#{homepage}/releases/download/#{version}/webscan_linux_amd64"
      sha256 "88ec3d89bb0b13e8e2119d2f4e8bcbbe3eadb1bc5be332c957e2eac4035c258d"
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
