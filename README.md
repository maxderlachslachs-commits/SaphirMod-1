# SaphirMod

Minecraft Launcher mit Modrinth-Anbindung für Windows und Linux.

## Entwickeln

```
npm ci
npm start
```

## Release

```
git tag v2.1.1
git push origin v2.1.1
```

Die fertigen Dateien liegen danach unter „Releases“.

## Linux

```
chmod +x SaphirMod-*.AppImage
./SaphirMod-*.AppImage
```

Unter Ubuntu 24.04 wird `libfuse2t64` benötigt. Alternativ das `.deb` installieren.

## Installieren

Windows: Setup starten und den Zielordner wählen.

Linux: AppImage und `install.sh` in denselben Ordner legen, dann `bash install.sh`.
