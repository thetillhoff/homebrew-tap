class Temingo < Formula
  desc "Minimal golang templater for websites"
  homepage "https://github.com/thetillhoff/temingo"
  license "MIT"
  version "v3.0.48"

  on_macos do
    on_arm do
      url "#{homepage}/releases/download/#{version}/temingo_darwin_arm64"
      sha256 "460297ecf817fad79037b86fec0633dc7e4157afd9f1a1b19e547537eb455125"
    end

    on_intel do
      url "#{homepage}/releases/download/#{version}/temingo_darwin_amd64"
      sha256 "3dc31bd6f515e019e2ae7a4166e675ff403464c28c4b98e4b6a4955722514989"
    end
  end

  on_linux do
    on_arm do
      url "#{homepage}/releases/download/#{version}/temingo_linux_arm64"
      sha256 "73600fd9406eab40cf44294bc6f5dcbd4d2787bedb75c8e1bb9ea30cf7cc3f93"
    end

    on_intel do
      url "#{homepage}/releases/download/#{version}/temingo_linux_amd64"
      sha256 "e7072dc4d549ab7eaa38fd493d1da4a76f91ed5fb0a0f740810b87fca10a1bee"
    end
  end

  def install
    # Rename the downloaded file to 'temingo' and install it
    bin.install Dir["temingo_*"].first => "temingo"
  end

  test do
    assert_match "#{version}", shell_output("#{bin}/temingo --version")
  end
end
