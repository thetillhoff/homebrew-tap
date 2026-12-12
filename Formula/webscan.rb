class Webscan < Formula
  desc "Verifies web things"
  homepage "https://github.com/thetillhoff/webscan"
  license "MIT"
  version "v5.4.76"

  on_macos do
    on_arm do
      url "#{homepage}/releases/download/#{version}/webscan_darwin_arm64"
      sha256 "851bb5313c411de4668b7ffdd5fed82dd3a473ae8c599acb3ddd94825d1080d1"
    end

    on_intel do
      url "#{homepage}/releases/download/#{version}/webscan_darwin_amd64"
      sha256 "237f3bf9fb1ea2218ee656beaffd1712c483dbeb3e5df7882176343e3ac40845"
    end
  end

  on_linux do
    on_arm do
      url "#{homepage}/releases/download/#{version}/webscan_linux_arm64"
      sha256 "3ab0c018321ca324d9563cfb1bcad7315ff55d2e9198da009465af1c5cf0ded7"
    end

    on_intel do
      url "#{homepage}/releases/download/#{version}/webscan_linux_amd64"
      sha256 "3893ef21cd3f364e48c8480b9aa53bf937a9dcde05aaee43daf1430bb21af17e"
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
