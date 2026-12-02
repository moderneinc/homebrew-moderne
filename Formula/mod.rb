class Mod < Formula
  desc "Automated code remediation."
  homepage "https://moderne.io"
  license :public_domain
  url "https://artifacts.codegenomeproject.org/maven/io/moderne/moderne-cli/4.14.3/moderne-cli-4.14.3-modw.sh"
  sha256 "5a0c8f7a1bc7c0841ffdf6324a5bef5e45a8ec581bb80179da28b88d47e98b1c"
  version "4.14.3"

  def install
    bin.install "moderne-cli-#{version}-modw.sh" => "modw"
    bin.install_symlink bin/"modw" => "mod"
  end

  test do
    system "#{bin}/mod", "--version"
  end
end
