# Galeria de sintaxe do Nightfall

Esta pasta é uma galeria ampla para inspecionar o **Nightfall Theme** no editor.
Os exemplos incluem construções comuns e avançadas das linguagens, inclusive
tokens que não têm uma regra específica em `tokenColors`.

Quando um token não é personalizado pelo tema, o VS Code usa a cor padrão da
linguagem/tema ou a classificação semântica fornecida pela extensão. Isso é
intencional: a galeria ajuda a comparar o que o Nightfall destaca e o que fica
com o realce padrão.

## Abrir a pré-visualização

1. Abra a pasta principal do projeto no VS Code.
2. Pressione `F5` para iniciar o Extension Development Host.
3. Na janela que abrir, use `Ctrl+Shift+P` ou `Cmd+Shift+P`.
4. Execute **Preferences: Color Theme** e selecione **Nightfall Theme**.
5. Abra os arquivos desta pasta no editor. Para comparar, mantenha dois ou mais
   arquivos lado a lado e percorra as construções destacadas nos comentários.

O tema também altera elementos da interface, como abas, editor, minimapa,
terminal, seleções e diferenças. Para conferir essas cores, use a janela do
Extension Development Host enquanto navega e edita as amostras.

## Arquivos

| Arquivo(s) | Construções para explorar |
| --- | --- |
| `markdown.md` | Tabelas, tarefas, notas de rodapé, HTML embutido, links de referência e blocos cercados |
| `typescript.ts`, `component.tsx` | Decorators, enums, overloads, tipos condicionais, mapped types, JSX, hooks e eventos |
| `python.py` | Protocolos, generics, pattern matching, async/await, context managers e comprehensions |
| `web.html`, `styles.css`, `styles.scss`, `styles.less` | SVG, elementos semânticos, nesting, cascade layers, queries, keyframes e recursos de preprocessadores |
| `config.jsonc`, `config.yaml`, `config.toml` | Comentários, anchors, aliases, tags, tabelas, datas e valores compostos |
| `query.graphql`, `query.sql` | Schemas, directives, unions, CTEs, window functions, casts e operações JSON |
| `script.sh`, `Makefile` | Expansões, heredocs, traps, receitas, regras padrão e funções do Make |
| `Example.java`, `Example.cs`, `example.go`, `example.rs` | Records, annotations, pattern matching, channels, traits, lifetimes e macros |
| `example.c`, `example.swift`, `Example.m` | Macros, ponteiros, protocols, property wrappers, actors, closures e mensagens Objective-C |
| `example.php`, `example.rb`, `example.lua`, `example.ps1` | Enums, atributos, pattern matching, metatables, pipelines e here-strings |
| `example.hs` | Typeclasses, tipos algébricos, guards, mônadas e comprehensions |
| `changes.diff` | Linhas adicionadas/removidas e cabeçalhos de comparação |

Os exemplos incluem recursos deliberadamente fora das regras específicas de
`tokenColors`, por exemplo annotations, decorators, macros, metaprogramação,
actors, lifetimes, patterns, SQL e sintaxes de configuração avançadas. Essas
partes permitem ver onde o Nightfall usa a cor padrão do VS Code ou o realce
semântico da extensão, em vez de uma regra TextMate própria.

Alguns realces dependem de extensões de linguagem. Se um arquivo abrir como
texto simples, instale ou habilite uma extensão que ofereça suporte à
linguagem. A galeria não precisa ser compilada: os trechos servem para
visualização do realce no editor.
