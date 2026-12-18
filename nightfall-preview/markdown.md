# Markdown: marcação além dos casos básicos

Este arquivo reúne recursos comuns e menos frequentes do Markdown. Edite o
arquivo para ver os tokens no editor; use **Markdown: Open Preview** para
comparar a renderização.

## Ênfase, escapes e links

Texto normal, **negrito**, *itálico*, ***ênfase combinada***, ~~tachado~~,
`código`, uma quebra  
de linha e caracteres escapados: \*não é itálico\*.

Links [inline](https://code.visualstudio.com/), [com título][docs] e uma
referência [reutilizada][docs]. Imagens também têm texto alternativo:
![Uma captura de exemplo](https://example.invalid/nightfall-preview.png)

[docs]: https://code.visualstudio.com/docs "Documentação do VS Code"

## Listas, tarefas e definições

- Item sem ordenação
    - Item aninhado com **ênfase**
    - Item com `código`

1. Primeiro passo
2. Segundo passo
     1. Subpasso

- [x] Conferir os tokens
- [ ] Comparar o tema em outro arquivo

Nightfall
: Um tema escuro para o editor.

## Citação e HTML embutido

> Citação simples com `código`.
>
> > Citação aninhada com **texto forte**.

<details>
    <summary>Conteúdo recolhível em HTML</summary>
    <p>Elementos HTML dentro do Markdown têm seus próprios tokens.</p>
</details>

## Tabela e linha horizontal

| Token | Exemplo | Alinhamento |
| :--- | :---: | ---: |
| Identificador | `themeName` | 1 |
| Valor | `"#11131B"` | 2 |

---

## Blocos de código com identificadores de linguagem

```typescript
type Theme = "Nightfall" | "Custom";
const select = (theme: Theme) => `Selected: ${theme}`;
```

```python
match status:
      case 200:
          print("OK")
      case _:
          print("Outro estado")
```

```sql
SELECT name, color
FROM theme_tokens
WHERE enabled IS TRUE;
```

## Notas, referências e separadores

Uma frase com nota de rodapé.[^one]

[^one]: A referência e a definição também são escopos de Markdown.

<!-- Comentário HTML: visível no editor, não na pré-visualização. -->
