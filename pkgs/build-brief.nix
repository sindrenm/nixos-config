{
  lib,
  buildGoModule,
  fetchFromGitHub,
}:

# Not in nixpkgs yet. Kept up to date by .github/workflows/update-build-brief.yml.
buildGoModule (finalAttrs: {
  pname = "build-brief";
  version = "0.2.1";

  src = fetchFromGitHub {
    owner = "static-var";
    repo = "build-brief";
    tag = "v${finalAttrs.version}";
    hash = "sha256-ZSq4gZVKO0wNrYpDTfEzscgQCttYdfKRfUXFoE56KdQ=";
  };

  vendorHash = "sha256-xUdU/6yymNaodNUKslljzenMQhaHwR9IGfsrl85EdkQ=";

  subPackages = [ "cmd/build-brief" ];

  ldflags = [
    "-s"
    "-w"
    "-X build-brief/internal/app.Version=${finalAttrs.version}"
  ];

  # The test suite shells out to Gradle wrappers, git and the install script.
  doCheck = false;

  meta = {
    description = "Wraps Gradle and prints a concise build summary for humans and AI agents";
    homepage = "https://github.com/static-var/build-brief";
    changelog = "https://github.com/static-var/build-brief/blob/v${finalAttrs.version}/CHANGELOG.md";
    license = lib.licenses.mit;
    platforms = lib.platforms.unix;
    mainProgram = "build-brief";
  };
})
