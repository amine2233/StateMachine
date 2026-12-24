/// A visitor that forwards every visit call to a list of wrapped visitors.
///
/// Use it to run several visitors over a graph in a single traversal.
///
///     var mermaid = MermaidVisitor()
///     var composite = CompositeVisitor([mermaid])
///     machine.accept(&composite)
public struct CompositeVisitor: StateMachineVisitor {
    /// The wrapped visitors, in the order they receive each visit call.
    public private(set) var visitors: [any StateMachineVisitor]

    /// Creates a composite forwarding to `visitors`, in order.
    ///
    /// - Parameter visitors: The visitors to forward every visit call to.
    public init(_ visitors: [any StateMachineVisitor]) {
        self.visitors = visitors
    }

    /// Forwards `state` to every wrapped visitor, in order.
    ///
    /// - Parameter state: The visited state.
    public mutating func visit(_ state: State) {
        for index in visitors.indices {
            visitors[index].visit(state)
        }
    }

    /// Forwards `transition` to every wrapped visitor, in order.
    ///
    /// - Parameter transition: The visited transition.
    public mutating func visit(_ transition: Transition) {
        for index in visitors.indices {
            visitors[index].visit(transition)
        }
    }
}
