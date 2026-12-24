/// A read-only visitor over a state machine's graph.
///
/// Conform to this protocol to add a new operation on ``State`` and ``Transition`` values —
/// diagram export, validation, statistics — without changing ``StateMachine/StateMachine`` or any
/// existing public API.
public protocol StateMachineVisitor {
    /// Called once for every state in the graph.
    ///
    /// - Parameter state: The visited state.
    mutating func visit(_ state: State)

    /// Called once for every transition in the graph.
    ///
    /// - Parameter transition: The visited transition.
    mutating func visit(_ transition: Transition)
}
