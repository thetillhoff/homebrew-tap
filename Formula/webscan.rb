class Webscan < Formula
  desc "Verifies web things"
  homepage "https://github.com/thetillhoff/webscan"
  license "MIT"
  version "v5.5.7"

  on_macos do
    on_arm do
      url "#{homepage}/releases/download/#{version}/webscan_darwin_arm64"
      sha256 "fae0fd07ce5cba4f09ba0b6a91bea238a09a43cc583406dae4d928d3349f082c"
    end

    on_intel do
      url "#{homepage}/releases/download/#{version}/webscan_darwin_amd64"
      sha256 "1db9f6569ac5d4273e4092ec5fa1c661955699596783a5d92f49339ae6476b9f"
    end
  end

  on_linux do
    on_arm do
      url "#{homepage}/releases/download/#{version}/webscan_linux_arm64"
      sha256 "5c28e0e97d99a1153649e7cb27c1d4de6192540f3c3b80cb8dd30890c8b72484"
    end

    on_intel do
      url "#{homepage}/releases/download/#{version}/webscan_linux_amd64"
      sha256 "80a7692de004f8b7501f6c293fd6250d70cc07959103b43260119d881402e324"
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
