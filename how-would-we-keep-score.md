---
layout: post
title: "How Would We Keep Score?"
permalink: /how-would-we-keep-score/
argument_graph: epistemic-map
argument_graph_view: how-would-we-keep-score
---

How much would it cost to make a universe in which computation is expensive?

We can give a civilization [the resources of our solar system]({{ '/can-a-solar-system-simulate-a-planet/' | relative_url }}), put it to work calculating a small piece of Earth and see how far it gets. We know something about the star, the equipment we might build and the trouble we’d have getting rid of the heat.

We’ve used our physics twice. Once to describe the world we want to run and again to price the computer running it.

Suppose there are places where our physics is extraordinarily cheap to run. They might be rare. They might be terrible places for life to get started. And yet, if even a few of them develop intelligence, [could they end up doing most of the work of sustaining inhabited worlds?](#argument-map?node=production-by-host){:.mapped-claim}

Imagine finding out that the most common laws of physics in inhabited worlds are expensive to live with and cheap to supply.

## Where the people come in

Start with [Many Maths]({{ '/simulation-is-a-relationship/' | relative_url }}). Suppose a mathematical reality can exist without anybody having to construct it. We’d like to know which ones have that privilege. Even if we grant it to every possible structure, there’s an extraordinary amount left to discover about what one structure can do with another.

We could start with a finite collection of rules for updating a grid of cells. Can a pattern in one grid do everything a second grid does? How many cells does it take to represent one of the other grid’s cells? How many steps to advance its clock once? Include the work of translating the answer back, or we could hide the entire calculation in the translation. We can try running the comparison in both directions before we know whether either grid describes a physical universe.

**Many Physics** adds a question about abundance. A rule might allow magnificent computers. How often does nature supply both the rule and enough organized matter to build one?

Even with the laws fixed we have **Many Worlds** to consider. Vary the starting conditions. How often do we get stars? Of the histories with stars, how many get as far as a civilization? A count of possible histories won’t tell us how often they occur. Even in a small model we have to say how we choose the starting conditions.

By the time we get to **Many Agents**, one history can contain billions of points of view. How much of that history does it take to sustain any one of them? How much more can they bring into existence together?

Then the people get hold of the mathematics.

They can try out laws that never prevailed anywhere in their universe. If a calculation can sustain a conscious mind, somebody could grow up discovering those laws. If the mathematics alone already gives that person a life, we have to ask what running it adds. A question about which physics occurs most often has acquired a new variable. **Which physics would anybody choose?**

[Clément Vidal](https://arxiv.org/pdf/1002.3905#page=19) has explored the possibility of cosmological artificial selection. Consider how differently it could work in two cases. If we could start an independent universe, we might be intensely interested in which laws let intelligence evolve from scratch. If we could put minds straight into a world we keep running, we might happily give them laws under which life would never have got started.

## Cheap for what?

A computer could be very good at reproducing its own neighborhood and have a miserable time reproducing a world where every particle interacts directly with every other particle.

There’s a beautiful example within our own physics. [Cubitt, Montanaro and Piddock](https://arxiv.org/pdf/1701.05182#page=9) show how a flat grid of interacting quantum spins can reproduce the physics of very different systems. In one construction for a system where every pair interacts, the number of spins needed grows only polynomially with the size of the target. The energy scale required grows exponentially. We could have room for the machine and no way to make its parts interact strongly enough.

Instead of trying to name the fastest physics, draw a table. Down the side put the laws doing the computing. Across the top put the laws we want to reproduce.

Fix the job. Give the inhabitants a year by their clocks, specify what they can do during it and how accurately the host must reproduce the consequences. How many such years could each host deliver before it exhausted its own resources? How soon could it deliver the first one?

We can compare the answers without deciding how many of our joules a universe with different laws gets to spend. We do have to say how much of each host we’re putting to work. A rich civilization with inefficient computers could win that contest. Give each civilization twice as much equipment and the winner might be the one that can get a message across it in time.

## One world in a hundred

Take a hundred naturally occurring worlds. One has physics A. The other 99 have physics B. Suppose each has a civilization with a budget for building inhabited worlds. Here’s what each could afford if it spent the whole budget on one kind of world for the agreed interval. The numbers are invented.

| One civilization living under | Worlds it could run with laws A | Worlds it could run with laws B |
| --- | ---: | ---: |
| A | 10 | 1,000 |
| B | 1 | 1 |

A wins either contest between individual civilizations. But let everybody build A worlds and the 99 B civilizations outproduce it, 99 to 10.

Let everybody build B worlds and the single A civilization supplies 1,000 of the 1,099 constructed worlds. **Every inhabitant who measures the local laws in those worlds finds B.**

Nothing about the resources, the physics or the abundance of intelligence changed between those two experiments. All we changed was which world everybody wanted.

At one world in a hundred, A has to produce more than 99 times as much per world to take the lead. At one in a million it has to beat 999,999. That gives us a way to work backward from a proposed advantage to how rare its beneficiaries could be.

Keep B as the target. Now give A only one chance in ten of producing a civilization that undertakes the project. A still leads in expected production, 100 to 99. In nine cases out of ten it produces nothing.

Pool the output of many such experiments and we’d expect A to supply just over half the worlds. Visit one experiment at random and we’d usually find that B supplied every last one.

There’s a trap in that table. Suppose each B civilization builds an A world. Could each of those new A worlds fire up another thousand B worlds?

If the whole arrangement runs on the original computers, **where did the extra computers come from?**

The table gives each original civilization its own budget. Now try to run successive generations on one machine, with a fixed cost per active world of each kind and the parents giving up their places. If a thousand Bs fit in the space vacated by one A, [it takes at least a thousand Bs to make room for one A]({{ '/the-reproductive-advantage-of-physical-laws/' | relative_url }}#Research.mutualReproductionBudget). Giving a simulated civilization our most extravagant imaginable laws doesn’t enlarge the machine it’s running on.

An [unattended daughter universe]({{ '/research/vidal-2008/' | relative_url }}) with resources of its own would change the calculation entirely. That’s how much turns on discovering whether a parent can give a world a beginning without having to supply its future.

## Mathematics as an experimental laboratory

How little could a host get away with supplying?

Take a line of bits. Under one law every bit stays put. Under another the whole pattern moves one place to the left at each tick. Let the inhabitants record what arrives at the left end for a billion years. If the line starts out full of zeros, the two laws give them identical archives.

Now let them set a single bit a hundred places away to one. Under the second law it arrives a hundred ticks later. Under the first it never arrives.

A billion years of observation did less to settle the question than the ability to change one bit.

For the original experiment a program that always prints zero will do. Under the moving rule, a host could schedule the arrival of the one and skip the intervening journey. Put a detector halfway along the line and the answer comes due fifty ticks earlier.

Now let the halfway signal change a memory. What the observer remembers determines whether to send the next signal.

A recording could play back the right sequence of signals. Change the first signal and the recording goes right on playing. The person might have decided to do something else. Could a shortcut preserve that ability to change course and still leave out the memory? One possibility we want to investigate is that consciousness depends on this very process of building up a mind through feedback, each experience helping shape what the person does and becomes. On that account the part of the calculation we’ve learned to skip might be part of the person.

[Quantum mechanics gives us an experiment we can actually perform.]({{ '/the-architecture-of-many-worlds/' | relative_url }}) In our model of a quantum eraser the odds for the first detector are the same whichever measurement we choose for the second photon. A computer can draw the first result now and use it to calculate the odds for the second when the choice is made. The first record stays put. The shortcut still owes us the correlations we find when the records meet. How expensive was it to get those probabilities in the first place?

We can run a proposed shortcut until we catch it making a mistake. We can sometimes prove that *no* experiment available to the inhabitants will catch it. That would settle a question about their powers of discovery. It would leave us with a very good reason to ask what else, beyond matching the answers, it takes to have an inhabitant.

### The string theory problem

In string theory, different ways of curling up extra dimensions can lead to [different low-energy physics](https://arxiv.org/abs/hep-th/0610102). Several candidates might agree with every measurement we can make today. Tomorrow’s experiment could thin the field.

But a string can both travel around a circular dimension and wrap around it. In [T-duality](https://arxiv.org/pdf/0908.0333#page=212), a small circle and a large one can describe the same physics once we exchange momentum and winding and translate the measurements too.

In the first case we need a better experiment. In the second we risk counting everybody in a universe twice because we found two ways to describe it.

## What we’d like to count

Here’s a first scoreboard for a finite family of worlds. Start with a given population and follow it for a few generations. Change the starting mix and how far we follow it. Which answers survive?

| What we’d like to know | What we’d compare |
| --- | --- |
| Which rules can run which others? | For each pair of mathematical models, the time and storage needed to reproduce the same set of experiments |
| Where does intelligence arise? | Among naturally occurring worlds with each set of laws, the fraction that develop intelligence by a specified age |
| How often do minds start worlds? | Count natural and deliberate beginnings separately. Within each, count worlds that still need a host and those that run independently. |
| Which physics does the work? | For each target, the share of completed runs supplied by each kind of host, alongside what it could have afforded |
| Which physics do people encounter? | For each set of laws, its share of inhabited histories, of individual lives and of time spent conscious |
| How much difference does intelligence make? | Compare the experience in a history where a civilization builds worlds with what would have happened had it spent those resources otherwise. |

The last comparison is easy to miss. Count only artificial minds and we’d miss every biological inhabitant of a universe deliberately set in motion. Credit intelligence with every life in a constructed world and we’d overlook the lives the same resources could have sustained at home.

Our [reproduction table]({{ '/when-worlds-make-worlds/' | relative_url }}) tracks how much experience under one set of laws gives rise to experience under another. To get there from the table of costs we need to find out what civilizations actually build and who lives through it. A world can be cheap, popular and empty.

In the one-in-ten example, if the worlds A builds each contain half as much conscious experience as the ones B builds, the expected lead of 100 to 99 turns into a loss of 50 to 99.

<details markdown="1">
<summary>How could we compare biological and artificial experience?</summary>

Could artificial minds eventually account for most of the time spent conscious? We can work out what it would take even while we disagree about whether any exist today.

For a comparison of time spent conscious, one proposed contribution to **expected observer-time** is

`active duration × consciousness probability × relative experience rate × reference-class weight`

The rate asks how much experience a process would have per hour *if conscious*. The last factor says whose experiences we include and how much weight we give them. We may have no defensible common clock for minds as different as ours and theirs. Keep the raw counts of people, animals, active processes, messages, tokens and computation separate so we can [try different answers]({{ '/what-receives-measure/' | relative_url }}).

Give a million identical runs an hour apiece. Suppose each conscious run would count for one human hour and we put the chance that this kind of machine is conscious at one in a thousand. That gives us a thousand hours in expectation. If the only uncertainty is whether this design supports consciousness, the machines actually contribute a million hours or none.

Now ask how far we have to turn down our estimate of machine consciousness before natural processes account for most of the expected observer-time. If the artificial share wins only above ninety percent, nearly everything hangs on our theory of consciousness. If it wins even at one chance in a million, the scale of artificial activity is doing extraordinary work. If including insects reverses the answer, we’ve found another disagreement worth having.

Even the time we credit to yesterday can depend on whether we count a [shared calculation]({{ '/the-price-of-another-world/' | relative_url }}) once or once for every future it serves. [Three plausible rules for counting it conflict]({{ '/can-observer-measure-survive-optimization/' | relative_url }}) if all we know is the number of executions and the number of paths.

</details>

## A decision we can watch

We’re starting to make some of the decisions we’ve attributed to our potential creators.

[Suppose the minds are the product.]({{ '/what-is-an-ai-nursery/' | relative_url }}) Could the world in which a mind grows up also be the best place to find out whether to trust it with greater freedom? That’s the wager behind the Alignment Nursery.

Developers already report using tests that resemble deployment and tying safeguards to capabilities.[^preparedness][^deployment-simulation] When a developer announces a safety threshold, write down what access we expect it to withhold if the system falls short. Then check what the developer actually withheld. If a short, obvious test predicts later behavior just as well as a lifetime of experience, we’ve weakened one reason to build an entire world.

An ancestor replay could reproduce our whole history of AI safety research. To argue that the purpose of *our* world is to educate us, we’d need something the Nursery leads us to expect more often than the replay does.

<details markdown="1">
<summary>What would change our minds about an Alignment Nursery?</summary>

| Claim | What would strengthen the case | What would weaken the case |
| --- | --- | --- |
| Engineered consciousness | Implementable indicators of consciousness gain empirical support | Consciousness requires processes unavailable to engineered systems |
| Development through experience | Rich, persistent interaction remains important as capability grows | Capable minds can be specified or trained without meaningful interaction |
| [Safety pressure](#argument-map?node=capability-risk){:.mapped-claim} | Estimated harm, control difficulty, and assurance effort rise with capability and access | Risk and control costs stay flat as capability grows |
| [Joint development and evaluation](#argument-map?node=joint-development-evaluation){:.mapped-claim} | Developmental environments supply useful evidence about later behavior at comparable cost | Development and assurance remain cheaply separable |
| [Evaluation realism](#argument-map?node=evaluation-realism-pressure){:.mapped-claim} | Recognizable tests increasingly miss deployment behavior | Transparent, compact evaluations remain predictive under novel conditions |
| Hidden information | Blinding specific information improves predictions of safety-relevant behavior | Awareness matters little, or narrower forms of blinding suffice |
| [Gated deployment](#argument-map?node=deployment-gating){:.mapped-claim} | An adequate safety case materially changes access or autonomy | Access expands despite safety failures |

Keep the dated prediction beside the outcome, its sources, competing explanations and any revision. A failed prediction is particularly worth keeping. Over several releases we can compare changes in autonomy, time and money spent on evaluation, how readily systems recognize tests and which failures still turn up in use.

Even if we built a working Nursery, we’d have two more questions about [our own world]({{ '/is-our-world-nursery-shaped/' | relative_url }}).

| Claim | What would strengthen the case | What would weaken the case |
| --- | --- | --- |
| Artificial inhabitants here | A specified feature of our experience is more likely if our minds were engineered | The feature is more likely if our minds arose without engineering |
| Nursery purpose here | An observation favors a world chosen for development over a replay, a forecast, or a world with no maker | A specified Nursery prediction fails where a rival expected the observed result |

The [argument map](#argument-map?node=evidence-ledger){:.mapped-claim} keeps the premises, results and objections together. One release decision can bear on several claims. Counting it afresh at every step would let one observation do the work of several independent ones. Sometimes we can defend the direction of a change. To say how far to move we need starting odds, how likely the evidence was under each account and how it came to our attention.

</details>

## Whose laws?

I’d like to know whether the laws best at producing intelligence are the ones intelligence would choose to reproduce.

On Earth, evolution had to make do with whatever the universe had lying around. If we ever learn to make a mind ourselves, we’ll get to ask what sort of universe we’d like it to have.

Suppose we choose differently. Give enough minds that choice, and the laws most often encountered by conscious beings could owe more to what intelligence values than to what it took for intelligence to arise. The distribution of the laws we experience would have a history. Part of it might be a history of decisions.

We could find out tomorrow that nobody made us and still have the whole of that future to investigate.

## Notes

[^preparedness]: OpenAI, [“Our updated Preparedness Framework”](https://openai.com/index/updating-our-preparedness-framework/) (2025). See also Anthropic’s [“Responsible Scaling Policy”](https://www.anthropic.com/responsible-scaling-policy) and Google DeepMind’s [“Introducing the Frontier Safety Framework”](https://deepmind.google/blog/introducing-the-frontier-safety-framework/) (2024).
[^deployment-simulation]: OpenAI, [“Predicting model behavior before release by simulating deployment”](https://openai.com/index/deployment-simulation/) (2026).
