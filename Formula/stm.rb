class Stm < Formula
  desc "This is a command line tool to help you get started with Solace PubSub+ Event Broker"
  homepage "https://github.com/SolaceLabs/solace-tryme-cli"
  version "1.0.1"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/SolaceLabs/solace-tryme-cli/releases/download/v1.0.1/stm-macos-x64-v1.0.1.zip"
      sha256 "a34dffdeaa39be65bad6e93dee5e7bc5c15606b07818e0e7671e1d902e9e1131"

      def install
        bin.install "stm-macos-x64" => "stm"
      end
    end

    on_arm do
      url "https://github.com/SolaceLabs/solace-tryme-cli/releases/download/v1.0.1/stm-macos-arm64-v1.0.1.zip"
      sha256 "3c8e8b4ca7ec863d1d14374267b23c9338af5e15cbb7d6c4f5f666a139196941"

      def install
        bin.install "stm-macos-arm64" => "stm"
      end
    end
  end

  test do
    system "#{bin}/stm", "--version"
  end
end
