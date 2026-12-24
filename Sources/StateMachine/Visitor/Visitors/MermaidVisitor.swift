/// Renders a graph as a `stateDiagram-v2` Mermaid diagram.
///
///     var visitor = MermaidVisitor()
///     machine.accept(&visitor)
///     print(visitor.output)
public struct MermaidVisitor: StateMachineVisitor {
    private var lines: [String] = []

    /// Creates an empty visitor.
    public init() {}

    /// Appends a `state` line for `state`.
    ///
    /// - Parameter state: The visited state.
    public mutating func visit(_ state: State) {
        lines.append("    state \(state.name)")
    }

    /// Appends an arrow line for `transition`.
    ///
    /// - Parameter transition: The visited transition.
    public mutating func visit(_ transition: Transition) {
        lines.append(
            "    \(transition.origin.name) --> \(transition.destination.name): \(transition.name)"
        )
    }

    /// The Mermaid `stateDiagram-v2` diagram built from every visited state and transition, in
    /// visit order.
    public var output: String {
        (["stateDiagram-v2"] + lines).joined(separator: "\n")
    }
}
