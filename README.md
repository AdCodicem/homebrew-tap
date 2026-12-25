# AdCodicem's Homebrew tap

Homebrew formulae for the tools of [AdCodicem.Pdf](https://github.com/AdCodicem/AdCodicem.Pdf).

## adpdf

`adpdf` reads, validates, repairs, merges and splits PDF documents. [The adpdf command](https://adcodicem.github.io/AdCodicem.Pdf/docs/reference/tool/)
describes it.

```bash
brew install adcodicem/tap/adpdf
adpdf --version
```

It installs the Native AOT executable that the AdCodicem.Pdf release attaches, with its notices, on:

- macOS Arm64, macOS 14 or later;
- Linux x64 under Homebrew, which needs OpenSSL's `libssl` from the system for the commands that write a PDF.

It is the same file that `dotnet tool install AdCodicem.Pdf.Tool` installs there. Elsewhere, install the .NET tool, as
[Install the tool](https://adcodicem.github.io/AdCodicem.Pdf/docs/guides/installing-the-tool) says.

The formula follows the latest stable release of AdCodicem.Pdf, or the latest preview while there is none.
[`update`](.github/workflows/update.yml) writes it every six hours. The workflow:

- checks every file against the build provenance attestation of the release;
- pins each download to that file's SHA-256;
- installs and tests the formula on macOS and Linux, then commits it.

A change made to `Formula/adpdf.rb` by hand is overwritten by the next release.

A problem with the tool belongs in [AdCodicem.Pdf's issues](https://github.com/AdCodicem/AdCodicem.Pdf/issues); one
with the formula, here.

## License

[MIT](LICENSE), as AdCodicem.Pdf is.
