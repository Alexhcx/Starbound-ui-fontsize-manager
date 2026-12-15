# Starbound UI & Font Scaler (Vanilla 1.4.4 win64)

Extensão nativa em C++ (`dbghelp.dll` proxy) para controlar **independentemente** o tamanho da interface (**UI Scale**) e o tamanho das **fontes** em tempo real no **Starbound Vanilla 1.4.4 (`win64/starbound.exe`)**, sem modificar o executável do jogo.

Ideal para jogar com mods que trazem painéis grandes ou textos longos (como **Frackin' Universe** e **Frackin' Interface**): você pode reduzir apenas o tamanho da fonte (ex.: `75%` ou `80%`) ou ajustar a escala da UI instantaneamente com atalhos de teclado, mantendo a quebra de linha (`wrapWidth`) e áreas de rolagem (`ScrollArea`) recalculando automaticamente via FreeType.

## Atalhos dentro do jogo

| Atalho | Ação |
|---|---|
| `Ctrl + F7` | Diminuir escala da UI (`4x -> 3x -> 2x -> 1x -> Auto`) |
| `Ctrl + F8` | Aumentar escala da UI (`Auto -> 1x -> 2x -> 3x -> 4x`) |
| `Ctrl + F9` | Diminuir tamanho das fontes (`-5%`, mínimo `40%`) |
| `Ctrl + F10` | Aumentar tamanho das fontes (`+5%`, máximo `250%`) |
| `Ctrl + F6` | Resetar para padrão (`UI: Auto`, `Fonte: 100%`) |
| `Ctrl + F5` | Recarregar `ui_scaler.ini` sem reiniciar o jogo |

Ao usar qualquer atalho, um aviso discreto aparece no topo da tela mostrando a escala atual de UI e fonte, e as configurações são salvas automaticamente em `win64/ui_scaler.ini`.

## Compilação e Instalação

1. **Compilar:**
   ```cmd
   build.bat
   ```
   Gera `build\dbghelp.dll` (totalmente autocontida, sem dependência extra de runtime).

2. **Instalar no Starbound:**
   ```cmd
   install.bat
   ```
   Copia `build\dbghelp.dll` para `D:\SteamLibrary\steamapps\common\Starbound\win64\`. Nenhum arquivo original do jogo é alterado ou substituído.

3. **Desinstalar:**
   ```cmd
   uninstall.bat
   ```
   Remove `dbghelp.dll` e `ui_scaler.log` de `win64\` (mantendo `ui_scaler.ini` caso queira preservar suas configurações).

## Configuração (`win64/ui_scaler.ini`)

Criado automaticamente na primeira execução do jogo:

```ini
[Settings]
uiScale=0              ; 0 = Auto (padrão do jogo), ou 1..4
fontScale=1.00         ; Multiplicador de fonte (0.40 .. 2.50)
fontStep=0.05          ; Passo de ajuste nos atalhos (5%)
scaleSpeechBubbles=0   ; 1 = também escala balões de fala no mundo
showToast=1            ; 1 = exibe aviso no topo da tela

[Hotkeys]
requireCtrl=1          ; 1 = exige Ctrl + tecla
vkUiDecrease=118       ; F7
vkUiIncrease=119       ; F8
vkFontDecrease=120     ; F9
vkFontIncrease=121     ; F10
vkReset=117            ; F6
vkReloadIni=116        ; F5
```

## Pontos de Hook (Engenharia Reversa via Ghidra — Starbound 1.4.4 win64)

Todos os offsets são verificados byte-a-byte em runtime antes de aplicar qualquer patch:

- `RVA 0x022130` (`Star::ClientApplication::render` -> `CALL Star::GuiContext::setInterfaceScale`): captura `GuiContext*`, processa atalhos e aplica `m_interfaceScale` (`[GuiContext + 0x70]`).
- `RVA 0x84A430` (`Star::GuiContext::setFontSize(uint)`): aplica `fontScale` ao tamanho em pixels enviado ao `Star::TextPainter` (FreeType TrueType `/hobo.ttf`), afetando todos os widgets e `CanvasWidget::drawText`.
- `RVA 0x84A460` (`Star::GuiContext::setFontSize(uint, int)`): aplica `fontScale` opcionalmente a balões de fala no mundo.
- `RVA 0x022345` (`Star::ClientApplication::render` -> `CALL Star::Cinematic::render`): desenha o toast de notificação usando o próprio `Star::GuiContext`.
