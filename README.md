# Nightfall Theme

Um tema escuro moderno e elegante para o Visual Studio Code, desenvolvido para
proporcionar uma experiência de programação confortável e visualmente agradável.

## Usar e testar

1. Abra esta pasta no Visual Studio Code.
2. Pressione `F5` para abrir uma janela de extensão (Extension Development Host).
3. Na nova janela, abra **Preferences: Color Theme** pela Paleta de Comandos
   (`Ctrl+Shift+P` / `Cmd+Shift+P`) e escolha **Nightfall Theme**.

## Personalizar

Edite [`themes/nightfall-color-theme.json`](./themes/nightfall-color-theme.json).
O arquivo está organizado em três áreas:

- **`colors`**: interface do VS Code e cores de elementos do editor. As seções
  têm comentários em português indicando o que cada grupo controla.
- **`tokenColors`**: cores e estilos da sintaxe. Cada regra associa escopos
  TextMate (por exemplo, comentários, strings e funções) a uma aparência.
- **`semanticTokenColors`**: cores para classificações semânticas fornecidas
  pelas extensões de linguagem; podem complementar ou prevalecer sobre as
  regras TextMate.

Os comentários ajudam a localizar o que personalizar; os valores de cor usam
hexadecimal (`#RRGGBB` ou `#RRGGBBAA`, com transparência opcional). Para criar
uma variação, altere as cores na seção desejada e recarregue a janela de
desenvolvimento.
