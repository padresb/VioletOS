import CoreGraphics

/// One primary mouse press owns the same touch slots until lift, even across the screen edge.
struct PointerTouch {
    enum Phase: UInt8 { case down = 1, move, up }

    struct Sample: Equatable {
        let phase: Phase
        let x, y: Int
        let mirrored: Bool
    }

    let width, height: Int
    private var held: Sample?

    init(width: Int, height: Int) {
        self.width = width
        self.height = height
    }

    /// A lost mouse-up (window switch, hide or detach) must not leave a finger down.
    mutating func interrupt() -> [Sample] {
        guard let last = held else { return [] }
        held = nil
        return [Sample(phase: .up, x: last.x, y: last.y, mirrored: last.mirrored)]
    }

    mutating func handle(_ phase: Phase, at p: CGPoint, in bounds: CGRect, flipped: Bool,
                         mirrored: Bool = false) -> [Sample] {
        guard bounds.width > 0, bounds.height > 0, p.x.isFinite, p.y.isFinite else { return interrupt() }
        func pixel(_ distance: CGFloat, _ span: CGFloat, _ count: Int) -> Int {
            min(count - 1, Int(max(0, min(span, distance)) * CGFloat(count) / span))
        }
        let x = pixel(p.x - bounds.minX, bounds.width, width)
        let y = pixel(flipped ? p.y - bounds.minY : bounds.maxY - p.y, bounds.height, height)
        if phase == .down {
            let lift = interrupt()
            guard bounds.contains(p) else { return lift }
            let first = Sample(phase: .down, x: x, y: y, mirrored: mirrored)
            held = first
            return lift + [first]
        }

        // A late drag or mouse-up after an interruption cannot start a new gesture.
        guard let last = held else { return [] }
        var out: [Sample] = []
        if last.x != x || last.y != y {
            // A fast flick may end past the last drag event. Send that position before lifting:
            // the legacy touch pipe has no coordinates on lift and (0, 0) can mean "last point".
            let next = Sample(phase: .move, x: x, y: y, mirrored: last.mirrored)
            held = next
            out.append(next)
        }
        if phase == .up { out += interrupt() }
        return out
    }
}
