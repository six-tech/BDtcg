---
title: Document loading
description: DocumentCatalog, ResourceId portability rules, LocalReferencePolicy, and lazy Resolution.Missing loops.
group: Resolution
order: 60
---

`bdtcg` never reads files or opens sockets. Every method that needs documents returns
`Resolution<T>`: either `.Ready(value)` or `.Missing(requests)`.

## Lazy loading loop

Only documents reachable from the active selection are requested:

```blood
loop () {
    match runtime.resolve(selection)? {
        .Ready(tokens) => return tokens,
        .Missing(requests) => {
            for req in requests {
                bdtcg.LocalReferencePolicy.check(req.referenced_from, req.original_reference)?
                let json = load_from_your_store(req.resource_id.as_str())?
                runtime.provide_requested_json(req, json)?
            }
            continue()
        }
    }
}
```

## Portable `ResourceId`

`ResourceId.parse` normalizes POSIX logical paths and rejects:

- Leading `/`, backslashes `\`, colons `:`, and fragments `#`
- Windows drive prefixes (`C:...`) and reserved device names (`CON`, `NUL`, `COM1`, ...)
- Control characters and `..` escapes above the root

`DocumentCatalog` separates `.Json` and `.Module` entries with a monotonic `revision: u64` and
rejects kind mismatches atomically.
