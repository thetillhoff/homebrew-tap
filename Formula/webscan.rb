class Webscan < Formula
  desc "Verifies web things"
  homepage "https://github.com/thetillhoff/webscan"
  license "MIT"
  version "v5.5.2"

  on_macos do
    on_arm do
      url "#{homepage}/releases/download/#{version}/webscan_darwin_arm64"
      sha256 "7696713a0bd94ad39db29bd0ea74c74c49af94deac6b2bd8b51c194426d41a00"
    end

    on_intel do
      url "#{homepage}/releases/download/#{version}/webscan_darwin_amd64"
      sha256 "7c55484678b394cae193da767cc1942d2421a4e807f475edd3620bcf5a1f5421"
    end
  end

  on_linux do
    on_arm do
      url "#{homepage}/releases/download/#{version}/webscan_linux_arm64"
      sha256 "8493dfe62bfa4c5626eec5a12eff56e8fcb60628f7bf686871811d07741ce7d1"
    end

    on_intel do
      url "#{homepage}/releases/download/#{version}/webscan_linux_amd64"
      sha256 "0d77c9c0e2c80a710967695df24de1a5da7feeeeddce52d308e05dcaf1b9e476"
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
