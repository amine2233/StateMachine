/// A graph element that can accept a ``StateMachineVisitor``.
public protocol StateMachineVisitable {
    /// Feeds `self` to `visitor`.
    ///
    /// - Parameter visitor: The visitor to feed.
    func accept<V: StateMachineVisitor>(_ visitor: inout V)
}

extension State: StateMachineVisitable {
    /// Feeds `self` to `visitor`.
    ///
    /// - Parameter visitor: The visitor to feed.
    public func accept<V: StateMachineVisitor>(_ visitor: inout V) {
        visitor.visit(self)
    }
}

extension Transition: StateMachineVisitable {
    /// Feeds `self` to `visitor`.
    ///
    /// - Parameter visitor: The visitor to feed.
    public func accept<V: StateMachineVisitor>(_ visitor: inout V) {
        visitor.visit(self)
    }
}

extension StateMachine: StateMachineVisitable {
    /// Walks every state then every transition, feeding each to `visitor`.
    ///
    /// Reads only ``StateMachine/StateMachine/states`` and
    /// ``StateMachine/StateMachine/transitions``, so it needs no `await` or actor isolation.
    ///
    ///     var visitor = MermaidVisitor()
    ///     machine.accept(&visitor)
    ///
    /// - Parameter visitor: The visitor to feed.
    public nonisolated func accept<V: StateMachineVisitor>(_ visitor: inout V) {
        for state in states {
            state.accept(&visitor)
        }
        for transition in transitions {
            transition.accept(&visitor)
        }
    }
}
