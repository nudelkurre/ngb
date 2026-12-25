{ pkgs, ... }:
with pkgs.python3Packages;

buildPythonApplication {
    pname = "ngb";
    version = "0.10.2";
    pyproject = true;
    src = ./.;

    build-system = [
        hatchling
    ];

    nativeBuildInputs = with pkgs; [
        wrapGAppsHook4
        gobject-introspection
        pkg-config
        makeWrapper
    ];

    buildInputs = with pkgs; [
        gtk4
        gtk4-layer-shell
    ];

    dependencies = [
        geopy
        meson
        meson-python
        ninja
        psutil
        pygobject3
        pyyaml
        requests
        screeninfo
        systemd-python
        tomli
        tomli-w
        tzlocal
    ];

    doCheck = false;

    makeWrapperArgs = [
        "--prefix"
        "LD_LIBRARY_PATH"
        ":"
        "${pkgs.gtk4-layer-shell}/lib"
    ];
}
