{
  stdenv,
  aeroshell-workspace-repo,
  kdePackages,
  cmake,
  ninja,
  nyakisato
}:
stdenv.mkDerivation {
  pname = "aeroshell-libtaskmanager";
  version = "2026-12-19";
  src = aeroshell-workspace-repo;

  ninjaFlags = [ "taskmanagerplugin" ];
  buildInputs = with kdePackages; [
    extra-cmake-modules kconfig ki18n
    kio knotifications kservice kwindowsystem
    libksysguard plasma-workspace
  ];
  nativeBuildInputs = [ cmake ninja ];
  dontWrapQtApps = true;
  installPhase = ''
    runHook preInstall
    ninja libtaskmanager/install
    runHook postInstall
  '';

  passthru.updateScript = nyakisato {
    subpaths = [ "libtaskmanager" ];
  };
}