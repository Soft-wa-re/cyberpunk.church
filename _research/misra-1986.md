---
---
A process with an empty input queue cannot conclude that no earlier message is in flight. Misra reviews how a [distributed simulation](#argument-map?node=event-order){:.mapped-claim} preserves the order of dependent events. A null message can promise that nothing earlier than a given time will arrive on a channel. The promise can release a waiting neighbour without inventing a physical event.

In the island example the alarm’s silence may require exactly this kind of information. Computing a safe bound, communicating it and avoiding deadlock all take work. Even perfect concurrency can leave the total event count unchanged.

**Open question.** How far ahead can a lab promise silence when a measurement controls its next transmission?
