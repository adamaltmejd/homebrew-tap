class Pinfold < Formula
  desc "Run coding agents inside isolated Linux micro-VMs on Apple silicon"
  homepage "https://github.com/adamaltmejd/pinfold"
  url "https://github.com/adamaltmejd/pinfold/releases/download/v0.26.0/pinfold-0.26.0-aarch64-apple-darwin",
      using: :nounzip
  version "0.26.0"
  sha256 "fb58f30b93a87e8f07416dde7a98f284c383ae352eac2d8fb476dfc6e11944bc"
  license "MIT"

  depends_on arch: :arm64
  depends_on macos: :tahoe

  def install
    bin.install "pinfold-#{version}-aarch64-apple-darwin" => "pinfold"

    entitlements = buildpath/"pinfold.entitlements"
    entitlements.write <<~XML
      <?xml version="1.0" encoding="UTF-8"?>
      <!DOCTYPE plist PUBLIC "-//Apple//DTD PLIST 1.0//EN" "http://www.apple.com/DTDs/PropertyList-1.0.dtd">
      <plist version="1.0">
      <dict>
      \t<key>com.apple.security.virtualization</key>
      \t<true/>
      </dict>
      </plist>
    XML

    # Sign a copy and rename it over the binary so macOS does not reuse a cached
    # code signature from the old inode.
    cp bin/"pinfold", bin/"pinfold.signed"
    system "codesign", "--sign", "-", "--force", "--identifier", "pinfold",
           "--entitlements", entitlements, bin/"pinfold.signed"
    mv bin/"pinfold.signed", bin/"pinfold"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pinfold --version")
    assert_match "com.apple.security.virtualization",
                 shell_output("codesign -d --entitlements - #{bin}/pinfold 2>&1")
  end
end
