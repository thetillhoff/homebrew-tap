class Webscan < Formula
  desc "Verifies web things"
  homepage "https://github.com/thetillhoff/webscan"
  license "MIT"
  version "v5.4.75"

  on_macos do
    on_arm do
      url "#{homepage}/releases/download/#{version}/webscan_darwin_arm64"
      sha256 "48d5aa6cb33ada647a0c6d646b14b14e5d6f3193b34559ed961c8b7b0811c237"
    end

    on_intel do
      url "#{homepage}/releases/download/#{version}/webscan_darwin_amd64"
      sha256 "6094745190ff43c5ab5e135d9effe1667b0f2fca4561299e6a15b35cbe541301"
    end
  end

  on_linux do
    on_arm do
      url "#{homepage}/releases/download/#{version}/webscan_linux_arm64"
      sha256 "1c072b1c8fb9c6a8ee14f7c362bca2ed30e7984ae878c217447d4414e2143d8b"
    end

    on_intel do
      url "#{homepage}/releases/download/#{version}/webscan_linux_amd64"
      sha256 "30233ec2d9e65061c1d2d519ce2923174725df00837eb5a39b22610f6e612726"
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
