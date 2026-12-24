import Testing
@testable import StateMachine

// MARK: Mocks

private enum Mocks {
    static let stateA = State("stateA")
    static let stateB = State("stateB")
    static let stateC = State("stateC")

    static let transitionA = Transition("transitionA", from: stateA, to: stateB)
    static let transitionB = Transition("transitionB", from: stateB, to: stateC)

    static let transitions = [transitionA, transitionB]

    static func machine() -> StateMachine {
        StateMachine(initialState: stateA, transitions: transitions)
    }
}

private struct RecordingVisitor: StateMachineVisitor {
    private(set) var visitedStates: [State] = []
    private(set) var visitedTransitions: [Transition] = []

    mutating func visit(_ state: State) {
        visitedStates.append(state)
    }

    mutating func visit(_ transition: Transition) {
        visitedTransitions.append(transition)
    }
}

@Suite
struct VisitorTests {
    @Test
    func fullTraversalVisitsEveryStateAndTransitionExactlyOnce() {
        let stateMachine = Mocks.machine()
        var visitor = RecordingVisitor()

        stateMachine.accept(&visitor)

        #expect(visitor.visitedStates == stateMachine.states)
        #expect(visitor.visitedTransitions == stateMachine.transitions)
    }

    @Test
    func mermaidVisitorRendersStateDiagram() {
        let stateMachine = Mocks.machine()
        var visitor = MermaidVisitor()

        stateMachine.accept(&visitor)

        #expect(
            visitor.output == """
            stateDiagram-v2
                state stateA
                state stateB
                state stateC
                stateA --> stateB: transitionA
                stateB --> stateC: transitionB
            """
        )
    }

    @Test
    func compositeVisitorForwardsEveryVisitToEveryWrappedVisitor() throws {
        let stateMachine = Mocks.machine()
        var composite = CompositeVisitor([RecordingVisitor(), RecordingVisitor()])

        stateMachine.accept(&composite)

        for visitor in composite.visitors {
            let recording = try #require(visitor as? RecordingVisitor)
            #expect(recording.visitedStates == stateMachine.states)
            #expect(recording.visitedTransitions == stateMachine.transitions)
        }
    }
}
