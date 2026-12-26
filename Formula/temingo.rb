class Temingo < Formula
  desc "Minimal golang templater for websites"
  homepage "https://github.com/thetillhoff/temingo"
  license "MIT"
  version "v3.0.52"

  on_macos do
    on_arm do
      url "#{homepage}/releases/download/#{version}/temingo_darwin_arm64"
      sha256 "02fa42c78facf93c5b1614e2166cebc48493c66fec8c6fb6d3bb0e84a1d524b0"
    end

    on_intel do
      url "#{homepage}/releases/download/#{version}/temingo_darwin_amd64"
      sha256 "a6a475ca8997b5c7835655030fc24d9d15085b8fd5defcf276b23d18502218df"
    end
  end

  on_linux do
    on_arm do
      url "#{homepage}/releases/download/#{version}/temingo_linux_arm64"
      sha256 "05d86d5b7846d63cafce30c3f522fccdd0da8f6d1454601fa8bfb60deaa56fb7"
    end

    on_intel do
      url "#{homepage}/releases/download/#{version}/temingo_linux_amd64"
      sha256 "36005f5d17791b5b4b46d2d191e099b9b847be455f8d9a136db547e3354fb3a8"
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
