// Compile alongside VioletAgent/PointerTouch.swift. No live guest or window server required.
import CoreGraphics

@main
enum PointerTouchHost {
    static func main() {
        typealias Sample = PointerTouch.Sample
        var touch = PointerTouch(width: 720, height: 1600)
        let bounds = CGRect(x: 10, y: 20, width: 360, height: 800)
        let center = CGPoint(x: 190, y: 420)
        func send(_ phase: PointerTouch.Phase, _ point: CGPoint, mirror: Bool = false) -> [Sample] {
            touch.handle(phase, at: point, in: bounds, flipped: false, mirrored: mirror)
        }

        // A click stays a click. Hover or a press outside this surface cannot steer it.
        precondition(send(.move, center).isEmpty)
        precondition(send(.down, .zero).isEmpty)
        precondition(send(.up, center).isEmpty)
        let down = Sample(phase: .down, x: 360, y: 800, mirrored: false)
        let up = Sample(phase: .up, x: 360, y: 800, mirrored: false)
        precondition(send(.down, center) == [down])
        precondition(send(.move, center).isEmpty)
        precondition(send(.up, center) == [up])

        // Check each position before mouse-up, including sub-point precision on a scaled screen.
        precondition(send(.down, center) == [down])
        for i in 1...300 {
            let p = CGPoint(x: center.x + CGFloat(i) / 2, y: center.y + CGFloat(i) / 2)
            precondition(send(.move, p) == [Sample(phase: .move, x: 360 + i, y: 800 - i, mirrored: false)])
        }
        precondition(send(.move, CGPoint(x: 999, y: -10)) == [
            Sample(phase: .move, x: 719, y: 1599, mirrored: false)
        ])
        // The release itself is the only event at the top left.
        precondition(send(.up, CGPoint(x: 10, y: 820)) == [
            Sample(phase: .move, x: 0, y: 0, mirrored: false),
            Sample(phase: .up, x: 0, y: 0, mirrored: false)
        ])

        // Option is sampled on press. Losing focus ends the same two contacts exactly once.
        precondition(send(.down, center, mirror: true) == [
            Sample(phase: .down, x: 360, y: 800, mirrored: true)
        ])
        precondition(send(.move, CGPoint(x: 20, y: 30)) == [
            Sample(phase: .move, x: 20, y: 1580, mirrored: true)
        ])
        precondition(touch.interrupt() == [Sample(phase: .up, x: 20, y: 1580, mirrored: true)])
        precondition(touch.interrupt().isEmpty)
        precondition(send(.move, center).isEmpty)
        precondition(send(.up, center).isEmpty)

        precondition(send(.down, center) == [down])
        precondition(send(.down, center) == [up, down])
        precondition(touch.handle(.move, at: center, in: .zero, flipped: true) == [up])
        // Late motion, duplicate release and modifier changes must not change touch ownership.
        precondition(send(.down, center) == [down])
        precondition(send(.move, center, mirror: true).isEmpty)
        precondition(send(.up, center, mirror: true) == [up])
        precondition(send(.up, .zero).isEmpty)
        let top = CGPoint(x: 10, y: 20)
        precondition(touch.handle(.down, at: top, in: bounds, flipped: true) == [
            Sample(phase: .down, x: 0, y: 0, mirrored: false)
        ])
        precondition(touch.handle(.up, at: center, in: bounds, flipped: true) == [
            Sample(phase: .move, x: 360, y: 800, mirrored: false), up
        ])
        print("PointerTouchHost: OK")
    }
}
