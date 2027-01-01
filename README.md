# eider-tokenizer

**BERT tokenization for [Eider](https://github.com/eider-lang/eider-lang) programs, written in Eider, with the same ids as Hugging Face's tokenizers.**

[Changelog](CHANGELOG.md)

> [!WARNING]
> **Alpha.** The API changes with Eider's minor versions. It has had no outside security audit.

- **The same ids.** It is compared with Hugging Face's `tokenizers` 0.23.2 on every Unicode character and on thousands of texts and pairs,
  at several length limits.
- **Reads `tokenizer.json`.** The file that comes with the model is all it needs.
- **Refuses what it does not know.** A file that asks for another kind of tokenizer is an error, never a wrong answer.
- **One text or a pair.** For embedding, and for rerankers that take a question and a text.

## Get started

You need [Eider](https://github.com/eider-lang/eider-lang#get-started) 0.13. In a project (`eider new app` makes one):

```sh
eider add tokenizer --git https://github.com/eider-lang/eider-tokenizer.git --version 0.13.0
```

## Example

The small vocabulary in [tests/data](tests/data) is enough for this one.

```rust
import std.fs
import tokenizer

fn main() -> Result[(), String] uses io, fs {
    let t = tokenizer.from_json(fs.read("tests/data/tokenizer.json".bytes())?, 512)?     // at most 512 tokens
    print(t.encode("The cat sat.").ids)
    let pair = t.encode_pair("the cat", "The cat sat.")
    print("{pair.ids} {pair.types}")          // types: 0 for the first text, 1 for the second
    Ok(())
}
```

```text
[2, 5, 6, 7, 32, 3]
[2, 5, 6, 3, 5, 6, 7, 32, 3] [0, 0, 0, 0, 1, 1, 1, 1, 1]
```

To run the model as well, see [eider-onnx](https://github.com/eider-lang/eider-onnx).

## Limits

- Only WordPiece with BERT's lower-case normalizer and layout, as in `all-MiniLM-L6-v2` and `ms-marco-MiniLM-L-6-v2`.
- The file's own truncation and padding are not used. You give the length limit, and nothing is padded.
- It gives ids, not the positions of tokens in the text, and does not turn ids back into text.

## Development

```sh
sh scripts/test.sh                                      # the tests
sh scripts/compare.sh TOKENIZER.json TEXTS.jsonl        # the wide comparison with the reference; needs Rust
```

## License

Copyright 2026 klxdev. Licensed under the [Apache License, Version 2.0](LICENSE).
