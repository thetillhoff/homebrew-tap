class Webscan < Formula
  desc "Verifies web things"
  homepage "https://github.com/thetillhoff/webscan"
  license "MIT"
  version "v5.4.73"

  on_macos do
    on_arm do
      url "#{homepage}/releases/download/#{version}/webscan_darwin_arm64"
      sha256 "5f0481856fad22bc840f96a53bcdaf4a2dbefc7a647abe6716679b048954a27e"
    end

    on_intel do
      url "#{homepage}/releases/download/#{version}/webscan_darwin_amd64"
      sha256 "33e6c698e9af4a16ca46fd653737d2cd65ca0d6b864410ffdb1d7d421e4dbc71"
    end
  end

  on_linux do
    on_arm do
      url "#{homepage}/releases/download/#{version}/webscan_linux_arm64"
      sha256 "0833dcab7ce39a73a13614b9a9180589f35efc3906f3aa7b8b432a487bf35ed1"
    end

    on_intel do
      url "#{homepage}/releases/download/#{version}/webscan_linux_amd64"
      sha256 "fbacd9dba4434c6d7c051b4362314b21778e917f57d7c142695d9c4f44aa2517"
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
