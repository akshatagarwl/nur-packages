{
  lib,
  rustPlatform,
  fetchCrate,
  pkg-config,
  zstd,
}:
rustPlatform.buildRustPackage rec {
  pname = "pmat";
  version = "3.46.0";
  src = fetchCrate {
    inherit pname version;
    hash = "sha256-r6Wcw8dU1B5noHuVuOd6fT0IuU1X8TXflTyvsZofc0M=";
  };
  cargoHash = "sha256-UseNRjmSVk5+YwJXBacDS9oZDj4kOOfkcRiaIkkMcXc=";
  nativeBuildInputs = [pkg-config];
  buildInputs = [zstd];
  # Upstream tests need network access or a rustup toolchain.
  doCheck = false;
  meta = {
    description = "Code quality and AI context toolkit (CLI, MCP, HTTP)";
    homepage = "https://github.com/paiml/paiml-mcp-agent-toolkit";
    license = with lib.licenses; [mit asl20];
    maintainers = [lib.maintainers.humancalico];
    mainProgram = "pmat";
  };
}
