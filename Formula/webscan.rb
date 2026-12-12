class Webscan < Formula
  desc "Verifies web things"
  homepage "https://github.com/thetillhoff/webscan"
  license "MIT"
  version "v5.4.77"

  on_macos do
    on_arm do
      url "#{homepage}/releases/download/#{version}/webscan_darwin_arm64"
      sha256 "10c67d2a6feabeed65cb076861a880e85ff89a5c47dfc773d392f423df15aba9"
    end

    on_intel do
      url "#{homepage}/releases/download/#{version}/webscan_darwin_amd64"
      sha256 "dbbf05817833c07ff4e522d6a20f103b997d590362ac6ac7371d73e0d9ec6bf7"
    end
  end

  on_linux do
    on_arm do
      url "#{homepage}/releases/download/#{version}/webscan_linux_arm64"
      sha256 "a161dbd0c16bdebd66cf0e6501d5cae854e9d5d33db4c13b2ae60b1c4722a515"
    end

    on_intel do
      url "#{homepage}/releases/download/#{version}/webscan_linux_amd64"
      sha256 "328913bac95509e05b21867389cfb22a0bc70dc5351d94ba84a54662bbf8c3ce"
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
