class Stm < Formula
  desc "This is a command line tool to help you get started with Solace PubSub+ Event Broker"
  homepage "https://github.com/SolaceLabs/solace-tryme-cli"
  version "1.0.2"
  license "Apache-2.0"

  on_macos do
    on_intel do
      url "https://github.com/SolaceLabs/solace-tryme-cli/releases/download/v1.0.2/stm-macos-x64-v1.0.2.zip"
      sha256 "dcf3b37deb6dfc4039b44d28619384c56425a1dab050a49f72796ff7c70bc727"

      def install
        bin.install "stm-macos-x64" => "stm"
      end
    end

    on_arm do
      url "https://github.com/SolaceLabs/solace-tryme-cli/releases/download/v1.0.2/stm-macos-arm64-v1.0.2.zip"
      sha256 "c02305d51a682e19370cc9f87e37f8a827f56886ad693542225f9e154c993977"

      def install
        bin.install "stm-macos-arm64" => "stm"
      end
    end
  end

  test do
    system "#{bin}/stm", "--version"
  end
end
