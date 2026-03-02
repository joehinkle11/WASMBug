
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