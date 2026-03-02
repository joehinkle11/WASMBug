# WASMBug

Reproduces a Swift-for-WASM bug: a `~Copyable` value is destroyed twice when targeting WebAssembly; native builds destroy it once as expected.

**Report:** [Swift Forums](https://forums.swift.org/t/possible-double-destruction-bug-for-copyable-type-when-targeting-wasm/85078)

## Code

```swift
@main
struct WASMBug {
    static func main() {
        var s = S(v: 5)
        s.v += 1
        s.v += 1
    }
}

struct S: ~Copyable {
    var v: Int
    
    init(v: Int) {
        print("S init v:\(v)")
        self.v = v
    }
    deinit {
        print("S deinit v:\(v)")
    }
}
```

## Output

**Native (expected):** one init, one deinit with the final value.

```
S init v:5
S deinit v:7
```

**WASM (bug):** one init but two deinits—one with the initial value, one with the final value.

```
S init v:5
S deinit v:5
S deinit v:7
```

**Run:** `./run_mac.sh` (native) or `./run_wasm.sh` (WASM).
