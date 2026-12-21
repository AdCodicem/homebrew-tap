# Written by the update workflow (.github/workflows/update.yml) from AdCodicem.Pdf's release of adpdf 0.2.0-preview.1164: every
# file it names was checked against the build provenance attestation of that release. A change made here by hand is
# overwritten by the next release.
class Adpdf < Formula
  desc "Read, validate, repair, merge and split PDF documents"
  homepage "https://adcodicem.github.io/AdCodicem.Pdf/"
  version "0.2.0-preview.1164"
  license "MIT"

  on_macos do
    depends_on arch: :arm64
    depends_on macos: :sonoma

    url "https://github.com/AdCodicem/AdCodicem.Pdf/releases/download/preview/0.2.0-preview.1164/adpdf-0.2.0-preview.1164-osx-arm64"
    sha256 "bf9f6cf82e057f3d26eac3537a8bb710ed9ba32df97608b9ab6c052dbb19b899"
  end

  on_linux do
    depends_on arch: :x86_64

    url "https://github.com/AdCodicem/AdCodicem.Pdf/releases/download/preview/0.2.0-preview.1164/adpdf-0.2.0-preview.1164-linux-x64"
    sha256 "da1af5ff17353004bf29531487625b41463507feeae57eb1d3933b74a2bcdb93"
  end

  resource "NOTICE" do
    url "https://github.com/AdCodicem/AdCodicem.Pdf/releases/download/preview/0.2.0-preview.1164/NOTICE"
    sha256 "218ec01b132fc3d5b07fadcc918857e68b34574856dec6f0559b6bee50d1911a"
  end
  resource "LICENSE-arlington-pdf-model" do
    url "https://github.com/AdCodicem/AdCodicem.Pdf/releases/download/preview/0.2.0-preview.1164/LICENSE-arlington-pdf-model"
    sha256 "c71d239df91726fc519c6eb72d318ec65820627232b2f796219e87dcf35d0ab4"
  end
  resource "LICENSE-dotnet.txt" do
    url "https://github.com/AdCodicem/AdCodicem.Pdf/releases/download/preview/0.2.0-preview.1164/LICENSE-dotnet.txt"
    sha256 "cfc21f5e8bd655ae997eec916138b707b1d290b83272c02a95c9f821b8c87310"
  end
  resource "THIRD-PARTY-NOTICES-dotnet.txt" do
    url "https://github.com/AdCodicem/AdCodicem.Pdf/releases/download/preview/0.2.0-preview.1164/THIRD-PARTY-NOTICES-dotnet.txt"
    sha256 "63602f4e12a4521c80c921faf58bd2abaabb376a5895dfe87857d4547c1c1179"
  end

  def install
    bin.install (OS.mac? ? "adpdf-#{version}-osx-arm64" : "adpdf-#{version}-linux-x64") => "adpdf"
    resources.each { |notice| notice.stage { prefix.install notice.name } }
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/adpdf --version")
  end
end
