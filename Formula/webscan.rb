class Webscan < Formula
  desc "Verifies web things"
  homepage "https://github.com/thetillhoff/webscan"
  license "MIT"
  version "v5.5.1"

  on_macos do
    on_arm do
      url "#{homepage}/releases/download/#{version}/webscan_darwin_arm64"
      sha256 "d48e490cc15a7ac059253125f60afe9d43fd4087b0a9311d22f931560760ab9f"
    end

    on_intel do
      url "#{homepage}/releases/download/#{version}/webscan_darwin_amd64"
      sha256 "baffdd5365a8a69f9ecac37bf7dd3cc95ec02fa2255ae4e6830a12b7f6419390"
    end
  end

  on_linux do
    on_arm do
      url "#{homepage}/releases/download/#{version}/webscan_linux_arm64"
      sha256 "562f299ffe1831f6dafe08530d487ed5e495349492992ec4920edaa2f4810a54"
    end

    on_intel do
      url "#{homepage}/releases/download/#{version}/webscan_linux_amd64"
      sha256 "388ab5f8e98e4492e00b5487e625b697f8256a0f9e1c927460acb63f21531eaf"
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
