# HANDOFF — Beyond Jump Mobile

## Pedido
App Android "Beyond Jump Mobile" sobre o Wugen (submódulo em `engine/`,
patches em `patches/`), APK compilado e publicado por este repositório na
pre-release `android-latest`, com atualizador lendo o `update.json` daqui.

## Estado (30/12/2026)
- Pronto: run 52854520430 (push na `main`, commit 732476b) verde e assinado
  com a chave dos secrets (certificado `CN=Beyond Jump Mobile,
  O=WanderlanLima`). Release `android-latest` (pre-release, build 6) com
  `beyond-jump-mobile.apk` (41 314 936 bytes), `.sha256` e `update.json`
  (versionCode 8000006, sha256 igual ao do `.sha256`).
- O keystore é um `.p12` do Windows: o alias da chave é o GUID do contêiner,
  não o `ANDROID_KEY_ALIAS`; o passo "Confere a chave" usa a única chave
  privada e avisa no log.
- Não verificado: o APK num celular (instalação, tema Beyond, download do
  catálogo, atualizador).

## Próximo passo verificável
1. Instalar o APK num celular, abrir, conferir o tema Beyond e baixar um
   personagem do catálogo.
2. Trocar o branch padrão do repositório para `main` (Settings → General).
3. Mandar os ícones do BJUS (README: "Ícone").
