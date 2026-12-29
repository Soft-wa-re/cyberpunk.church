# Solar System simulation budget appendix

Worked details for [Can a Solar System Simulate a Planet?](../_posts/2026-12-24-can-a-solar-system-simulate-a-planet.md). The numerical bounds use specified workloads and engineering assumptions. [SolarCompute.lean](SolarCompute.lean) checks the capacity criteria, rounded planetary examples and projection. The following local circuit example is a separate calculation on paper.

## One reader

Use a grid of qubits with a fixed schedule of disjoint one-site and nearest-neighbor two-site gates per layer. Start from independent zeros. Include the gates that prepare memories, incoming signals and the reader. Decisions can control later operations locally. A remote controller with free access to the whole grid would invalidate the count.

For the first *D* layers, retain the block the reader occupies (side *b*) and *D* extra sites on each side in every direction. A gate crossing the outer boundary at layer one could first change a site *D* steps from the block. It has only *D − 1* layers left, so no influence can arrive. Later crossings have even less time. Equivalently, propagate an observable backward through the circuit. Disjoint gates cancel against their inverses. Each remaining layer widens its support by at most one site on each side. Include the record wires and any feedback in this calculation to obtain the joint law of successive decisions. [Evenbly and Vidal, Fig. 12](https://arxiv.org/pdf/0707.1454#page=9) use this cancellation in a different network.

A simple implementation spends at most *(b + 2D)ᵈ* live circuit qubits and *D(b + 2D)ᵈ* gate slots in *d* dimensions. It can execute the quantum circuit directly. No classical table of amplitudes is assumed. For a budget of *G* gates and *Q* qubits, the entire rectangular schedule fits when

    (b + 2D)ᵈ ≤ min(Q, floor(G / D))      for D > 0.

This tests a reservation of one slot per site per layer. Failing it leaves other schedules open. The qubit count covers the modeled circuit. Host control, error correction, communication, cooling and serial speed must be provided at the assumed effective prices or charged separately.

At the essay’s rounded sunlight and gate price, *G* = 3.83 × 10<sup>42</sup> per 10 ms, with *Q* = 10<sup>45</sup>. At *D* = 10<sup>13</sup>, the work limit allows 3.83 × 10<sup>29</sup> sites per layer. A cube of that many sites is only about 7.26 × 10<sup>9</sup> sites across. The padding alone would need 2 × 10<sup>13</sup>. At *D* = *b* = 10<sup>10</sup>, a cube of side 3 × 10<sup>10</sup> fits both limits. These clocks define different circuits. Slowing a fixed physical model by dropping steps would require a separate exact derivation.

Keep the second clock fixed at 10<sup>12</sup> layers per second and the central block at 10<sup>10</sup> sites across. Compare total reservations from the same initial state, with equal elapsed time inside and outside.

| Duration | Box width | Reserved gate slots | Solar gate budget |
| --- | ---: | ---: | ---: |
| 10 ms | 3 × 10<sup>10</sup> | 2.70 × 10<sup>41</sup> | 3.83 × 10<sup>42</sup> |
| 30 ms | 7 × 10<sup>10</sup> | 1.029 × 10<sup>43</sup> | 1.149 × 10<sup>43</sup> |
| 40 ms | 9 × 10<sup>10</sup> | 2.916 × 10<sup>43</sup> | 1.532 × 10<sup>43</sup> |

### The same experiment with shrinking boxes

For layer *t* = 1, …, *D*, reserve a slot for each output site within *D − t* lattice steps of the central block, using a cube to cover that set. Execute every gate with at least one output in the cube, including gates whose other output falls outside. Their inputs fit inside the preceding cube because each gate reaches at most one site away. Gates are disjoint within a layer. This counts each required gate at least once, including those that bring control signals and intermediate records into the block. The construction assumes a fixed horizon and the same initial state. Keep all wires if necessary within the original memory allowance.

    S = sum over r = 0, …, D−1 of (b + 2r)³
      = Db³ + 3b²D(D−1) + 2bD(D−1)(2D−1) + 2D²(D−1)²
      ≤ ((b + 2D)⁴ − b⁴) / 8

The upper bound integrates an increasing function from 0 to *D*. At *b* = 10¹⁰, *D* = 4 × 10¹⁰, the sum is approximately 8.20 × 10⁴² slots. The outer cube has 7.29 × 10³² sites. At *D* = 10¹⁰ the sum is approximately 1.00 × 10⁴¹. For fixed *b*, the leading term is 2*D*⁴, compared with 8*D*⁴ in the full box. Neither reservation is a lower bound. The sunlight comparison totals energy over an interval. It does not guarantee the instantaneous power, energy storage, parallelism or synchronization required to execute the early layers.

### The next decision

For an on-demand implementation, follow the inputs of each requested event backward, including control wires, until reaching already executed gates or initial inputs. Execute the new gates in causal order. Keep the joint state on wires that could be used later, including outputs entangled with the reader. A gate that has not yet run may act on a retained wire tomorrow. The wire may have to wait for it. This is a change in execution order on disjoint wires. It needs no copies of unknown quantum states.

For a realized sequence of requests let *Cᵢ* contain all the gates needed by request *i* in that circuit. If the necessary outputs are retained, the new gates at step *i* are those in *Cᵢ* outside the union of the earlier sets. Add the cost of finding, storing and delivering them. This is an achievable gate count under the stated access and storage assumptions. It can overcount work that cancels algebraically, as in [the lamp experiment](../_posts/2026-12-23-in-defense-of-simulating-with-quantum-mechanics.md#the-third-reading). Budgets for every possible choice require checking every allowed sequence. Expected work needs a distribution over choices.

The rectangular schedule protects its center only through the chosen horizon. For a fixed central cube in a large three-dimensional grid, the leading term of the reservation is 8*D*⁴. The box cannot be restarted at each decision without preparing the correct new boundary state. A contrasting case is the [basic collision model, equations 4.5–4.7](https://arxiv.org/pdf/2106.11974#page=25). Fresh independent particles each interact once and never influence the retained system again. Discarding each outgoing particle gives exact reduced dynamics and fixed work per encounter for fixed gates. Include the supply of fresh particles and disposal of spent ones. A later interaction with an outgoing particle can invalidate this reduction.

Whether any of these circuits sustains a conscious reader with our experiences is an additional physical and philosophical premise. No value of *b* or *D* for that task is inferred from body mass, sensory bandwidth or the time window.

## A millennium of doublings

Start at 10<sup>18</sup> useful operations per second for a specified workload. That is a scale marker. November 2026's TOP500 measured 2.198 × 10<sup>18</sup> floating-point operations per second on HPL for LineShine. A benchmark FLOP, a useful model update, and a logical quantum gate are different units. For the classical and quantum scenarios below, stipulate the growth and efficiency assumptions separately in each workload's own units. Moore originally tracked components per chip. The growth assumption here includes better algorithms, better machines, and building more of them. [Moore’s original article](https://web.stanford.edu/class/cs114/readings/moore.pdf) · [TOP500](https://www.top500.org/lists/top500/2026/11/)

| Useful-throughput doubling time | Doublings in 1,000 years | Uncapped operations per second in 3026 |
| --- | ---: | ---: |
| 2 years | 500 | 3.3 × 10<sup>168</sup> |
| 10 years | 100 | 1.3 × 10<sup>48</sup> |
| 20 years | 50 | 1.1 × 10<sup>33</sup> |
| 50 years | 20 | 1.0 × 10<sup>24</sup> |

The two-year extrapolation is already far above a generous physical ceiling. Seth Lloyd's model gives about 5.4 × 10<sup>50</sup> elementary operations per second per kilogram if the full rest energy participates. At roughly 2 × 10<sup>30</sup> kilograms for the Solar System, overwhelmingly in the Sun, that gives about 10<sup>81</sup> such operations per second. An Earth mass under the same calculation gives about 3 × 10<sup>75</sup>. These are upper bounds in the physical model. Dividing them tells us the ratio of the mass budgets. It does not establish how many Earth simulations the larger machine can execute. [Lloyd](https://arxiv.org/abs/quant-ph/9908043) · [Solar mass](https://pdg.lbl.gov/2024/reviews/rpp2024-rev-astrophysical-constants.pdf) · [Earth mass](https://nssdc.gsfc.nasa.gov/planetary/factsheet/earthfact.html)

## Spend sunlight or spend the Sun

A **solar-powered** installation retains the Sun and intercepts its luminosity of about 3.83 × 10<sup>26</sup> watts. Give the installation an illustrative effective cost of 10<sup>−18</sup> joules per *useful* operation, including the power spent to deliver it. At full capture this yields 3.8 × 10<sup>44</sup> operations per second. The ten-year doubling trajectory runs into that ceiling. At 10<sup>−12</sup> joules per useful operation the ceiling is 3.8 × 10<sup>38</sup>, and at 10<sup>−24</sup> it is 3.8 × 10<sup>50</sup>. These are sensitivity tests at fixed efficiency, with no claim that a particular computer attains those efficiencies. Multiply by the fraction of captured power allocated to the workload if it gets less than all of it. At 300 K, radiating the full solar output as waste heat would take about 8 × 10<sup>23</sup> square meters of ideal emitting area. Aggregate throughput also leaves communication and serial depth to be priced. [NASA solar luminosity](https://nssdc.gsfc.nasa.gov/planetary/factsheet/sunfact.html)

A **mass-conversion** installation spends some of the system's mass itself. Its full rest-energy stock is about 1.8 × 10<sup>47</sup> joules. Spending that entire stock uniformly over a thousand years would average 5.7 × 10<sup>36</sup> watts, or 5.7 × 10<sup>54</sup> operations per second at the illustrative 10<sup>−18</sup> joules per operation. This is an extreme arithmetic ceiling for that efficiency. Spending the entire stock leaves no matter for the computer. For an explicit split, spend 10% of the stock over the millennium and assign the other 90% to infrastructure. Even with perfect mass-to-usable-energy conversion, that gives 5.7 × 10<sup>53</sup> operations per second and about 1.8 × 10<sup>30</sup> kilograms for hardware. This scenario replaces the solar-powered case. It consumes a finite stock, while Lloyd's bound concerns energy participating in computation at a given time.

### Where does the heat go?

Here is an idealized heat estimate. Assume the installation runs steadily, its usable power ultimately becomes heat on site, and perfect blackbody surfaces radiate into cold space. The Stefan–Boltzmann law gives the required emitting area as power divided by σ times temperature to the fourth power. Count both sides if both can radiate freely. [NASA on blackbody radiation](https://ntrs.nasa.gov/api/citations/19990024831/downloads/19990024831.pdf#page=8)

| Power to reject | Emitting area at 300 K | Temperature with the sunlight case's emitting area |
| --- | ---: | ---: |
| Full sunlight, 3.83 × 10<sup>26</sup> W | 8.3 × 10<sup>23</sup> m² | 300 K |
| 10% mass conversion, 5.7 × 10<sup>35</sup> W | 1.2 × 10<sup>33</sup> m² | 59,000 K |
| Full-stock thought experiment, 5.7 × 10<sup>36</sup> W | 1.2 × 10<sup>34</sup> m² | 105,000 K |

At 300 K the 10% scenario needs about 1.5 billion times the sunlight case's emitting area. The hot figures are radiator temperatures under the same-area assumption. Keeping the computer cooler while rejecting heat at those temperatures would require a separate heat-transport and power budget. Directing useful energy out of the installation would change the on-site heat load. The mass stock therefore gives a ceiling on supplied power. Reaching it as sustained computing throughput requires somewhere for that power to go.

### Can an operation use that little energy?

Landauer's limit at 300 K is about 2.9 × 10<sup>−21</sup> joules for irreversibly erasing one independent unknown bit in an ideal reset. A useful operation may erase several bits, a fraction of a bit on average, or none. The comparison below gives erasure the whole energy budget. Real hardware has other costs too. [Bérut et al. on Landauer's limit](https://www.nature.com/articles/nature10872)

| Energy per useful operation | How much irreversible erasure that energy buys at 300 K |
| --- | ---: |
| 10<sup>−12</sup> J | 3.5 × 10<sup>8</sup> bits |
| 10<sup>−18</sup> J | 350 bits |
| 10<sup>−24</sup> J | About one bit per 2,900 operations |
| 5.7 × 10<sup>−32</sup> J, the direct-quantum power target below | About one bit per 50 billion gates |

Reversible computing would have to keep irreversible erasure below those rates while still delivering the required work. It can recover scratch space by undoing intermediate calculations, at a cost in extra work or retained state. If you instead budget one irreversible bit reset per operation, the two lowest energy figures require reset temperatures of about 0.10 K and 6 nanokelvin, respectively, even before other costs. Cooling the reset stage shifts the heat-rejection problem. Refrigeration draws power and colder radiators of the same area reject less heat. These comparisons show how much the aggressive efficiencies demand. They leave the cost of an actual reversible or cooled computer open. [Bennett on reversible computation](https://www.cs.princeton.edu/courses/archive/fall06/cos576/papers/bennett73.html)

## Workload assumptions

**A modeled civilization.** An Earth-sized surface has about 5.1 × 10<sup>8</sup> square kilometers. At one square kilometer per horizontal cell and 100 vertical layers, an illustrative environmental grid has about 5 × 10<sup>10</sup> cells. At 10<sup>4</sup> operations per cell per ten-second update, it uses about 5 × 10<sup>13</sup> operations per simulated second. This grid alone does not model biology, chemistry, cities, or what a microscope sees. Give ten billion modeled people a separate budget of 10<sup>18</sup> operations per person per second, for 10<sup>28</sup> in total. Whole-brain-emulation estimates depend heavily on the chosen level of detail. Here the per-person number is an input, and whether any given model produces conscious experience is open. [NASA surface area](https://science.nasa.gov/moon/by-the-numbers/) · [Sandberg and Bostrom’s emulation roadmap](https://ora.ox.ac.uk/objects/uuid%3Aa6880196-34c7-47a0-80f1-74d32ab98788)

Price the complete hypothetical workload at a round 10<sup>30</sup> useful operations per second and 10<sup>27</sup> live classical bits, allowing substantial headroom above those two examples. If the installation supplies 10<sup>30</sup> usable classical bits and the solar-powered rate above, one such model fits. The arithmetic maximum is 1,000 simultaneous worlds, limited by the assumed storage provision. That maximum assumes perfectly divisible capacity and no sharing or scheduling effects. Under the twenty-year doubling trajectory the rate budget at year 1,000 would be about 1.1 × 10<sup>33</sup>, still enough for this particular workload. At the fifty-year rate the projection would fall short. At the assumed 10<sup>−18</sup> joules per useful operation, one coarse world draws about 1 TW. If that power is all rejected as heat, ideal radiators at 300 K need about 2,200 km² of emitting area.

**A direct quantum model.** Divide Earth's mass by an illustrative mean atomic mass of 6 × 10<sup>−26</sup> kilograms and get roughly 10<sup>50</sup> atoms. Choose 100 logical qubits per atom for a toy discretization, and charge 100 logical gates per atom per femtosecond of simulated time. That prices one real-time model at **10<sup>52</sup> live logical qubits and 10<sup>67</sup> logical gates per second**. Those are explicit settings for a direct calculation. They do not establish the resources required for arbitrary initial states, all physical scales, or a specified error bound. Ideal quantum hardware can carry the quantum state directly. It still needs a preparable starting state and a simulation algorithm at the desired accuracy. [Lloyd on local quantum simulation](https://doi.org/10.1126/science.273.5278.1073)

For the solar-powered case, allocate a round 10<sup>27</sup> kilograms to quantum hardware at an illustrative 10<sup>18</sup> usable logical qubits per kilogram, giving 10<sup>45</sup> qubits. With the same 10<sup>−18</sup> joules per logical gate and full sunlight, the direct workload is short by about **seven orders of magnitude in memory and 22 in gate rate**. Even the 10% mass-conversion scenario at those engineering parameters is short by about four orders in memory and thirteen in rate. For the latter to fit on its power budget alone would take roughly 6 × 10<sup>−32</sup> joules per useful gate or less. The Lloyd ceiling lies above the chosen direct workload, so it cannot exclude an Earth-scale quantum simulation. An architecture would have to deliver the required useful gates, hold the joint state, and coordinate the work. A 1 AU link alone takes roughly eight minutes at light speed, so high aggregate gate rate is useful only if the algorithm keeps most time-critical work local.

## When is it worth putting a civilization in software?

Suppose a researcher wants variants of the same industrial transition. A reusable simulated setup costs 200 work units to reach. Saving, storing and restoring it for the planned trials costs another 50. Each simulated continuation costs 40. A fresh physical trial capable of answering the same question costs 100. At four trials the virtual version costs 410 versus 400. At five it costs 450 versus 500.

[The general break-even test](https://cyberpunk.church/can-a-solar-system-simulate-a-planet/#argument-map?node=solar-checkpoint-native-comparison) compares the shared setup and overhead with the total per-trial savings. This gives simulation a reason to exist even when running one trial directly would be cheaper. It assumes comparable experimental outputs and uses total work as the objective. A physical process that can also be restarted cheaply changes the comparison. So does a simulation whose reset fails to restore a relevant variable.

For a model with a classical saved state, branching from a checkpoint is a meaningful option. An arbitrary unknown quantum state cannot simply be cloned into independent branches. The uncertain part must be re-prepared, recomputed, or retained in an architecture that supplies the required experiments. Charge those costs before claiming the saving. [Wootters and Zurek on no-cloning](https://www.nature.com/articles/299802a0)
