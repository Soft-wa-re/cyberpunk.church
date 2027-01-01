import Research.Literature
import Research.Expansion
import Research.ReplayYield
import Research.FrontierForecast
import Research.GrowingCensus

namespace Research.InterstellarCompetition

private def topic := "Interstellar competition and simulation"
private def viewId := "interstellar-competition"

private def commons : Paper :=
  { id := "hanson-1998", title := "Burning the Cosmic Commons: Evolutionary Strategies for Interstellar Colonization",
    authors := ["Robin Hanson"], year := 1998, venue := "Working paper · 1 July",
    url := "https://hanson.gmu.edu/filluniv.pdf",
    note := "The model selects for strategies that propagate along a frontier of resource sites under specific travel and resource assumptions.",
    topic, view := viewId, question := "Which strategies propagate at a frontier with delayed coordination?",
    anchors := ["fermi-question", "historical-substitution"] }

private def grabby : Paper :=
  { id := "hanson-et-al-2021", title := "If Loud Aliens Explain Human Earliness, Quiet Aliens Are Also Rare",
    authors := ["Robin D. Hanson", "Daniel Martin", "Calvin McCarter", "Jonathan Paulson"], year := 2021,
    venue := "The Astrophysical Journal 922(2), 182", url := "https://arxiv.org/abs/2102.01522",
    note := "A hard-steps birth model and a visible expanding frontier condition where and when independent civilizations emerge.",
    topic, view := viewId, question := "How could expanding domains set a deadline for independent origins?",
    anchors := ["fermi-question", "historical-substitution", "matching-histories"] }

private def expanding : Paper :=
  { id := "olson-2015", title := "Homogeneous cosmology with aggressively expanding civilizations",
    authors := ["S. Jay Olson"], year := 2015, venue := "Classical and Quantum Gravity 32, 215025",
    url := "https://arxiv.org/abs/1411.4359",
    note := "The phase-transition analogy gives domain coverage, competition and visibility within a homogeneous cosmology.",
    topic, view := viewId, question := "How do competing fronts change the unoccupied volume?",
    anchors := ["fermi-question", "historical-substitution"] }

private def spreading : Paper :=
  { id := "armstrong-sandberg-2013", title := "Eternity in six hours: Intergalactic spreading of intelligent life and sharpening the Fermi paradox",
    authors := ["Stuart Armstrong", "Anders Sandberg"], year := 2013, venue := "Acta Astronautica 89, 1–13",
    url := "https://doi.org/10.1016/j.actaastro.2013.04.002",
    note := "An exploratory engineering study of intergalactic expansion if probes can bootstrap local industry.",
    topic, view := viewId, question := "What would autonomous off-world industry change about the scale of expansion?",
    anchors := ["fermi-question", "historical-substitution"] }

private def races : Paper :=
  { id := "sandberg-2018", title := "Space races: settling the universe fast",
    authors := ["Anders Sandberg"], year := 2018, venue := "Future of Humanity Institute · Technical report",
    url := "https://www.fhi.ox.ac.uk/wp-content/uploads/space-races-settling.pdf",
    note := "The resource model includes a transparent race between groups and a tradeoff between early departure and resource accumulation.",
    topic, view := viewId, question := "When can waiting for resources improve a group's eventual reach?",
    anchors := ["fermi-question", "historical-substitution"] }

private def contact : Paper :=
  { id := "fischer-avrashi-2024",
    title := "Identifying optimal decision-making strategies and determining effective messaging to maximize the expected outcomes of potential human–extraterrestrial encounters",
    authors := ["Ilan Fischer", "Shacked Avrashi"], year := 2024, venue := "International Journal of Astrobiology 23, e21",
    url := "https://doi.org/10.1017/S1473550424000144",
    note := "The authors compare decision rules in two-by-two games with assumptions about strategic similarity.",
    topic, view := viewId, question := "How much can a small game say about an uncertain encounter?",
    anchors := ["fermi-question", "worlds-as-history-search"] }

private def delay : Paper :=
  { id := "tan-2026", title := "Strategic Temporal Opacity in Interstellar Interaction: Light-Speed Delay, Outdated Beliefs and Asynchronous Action in a Bayesian Game",
    authors := ["Kwan Hong Tan"], year := 2026, venue := "Zenodo · Preprint, 19 September",
    url := "https://zenodo.org/records/22843502",
    note := "A two-state Markov model derives how predictive information about an interlocutor decays with the age of a signal.",
    topic, view := viewId, question := "How much can a light-delayed signal still tell us about the sender?",
    anchors := ["fermi-question", "worlds-as-history-search"] }

private def risks : Paper :=
  { id := "naude-2023", title := "Extraterrestrial Artificial Intelligence: The Final Existential Risk?",
    authors := ["Wim Naudé"], year := 2023, venue := "IZA Discussion Paper No. 15924",
    url := "https://docs.iza.org/dp15924.pdf",
    note := "A speculative working paper linking postbiological expansion to existential stakes in possible encounters.",
    topic, view := viewId, question := "What changes if interacting with an expansionist civilization has existential stakes?",
    anchors := ["capability-risk", "fermi-question"] }

private def information : Paper :=
  { id := "howard-1966", title := "Information Value Theory",
    authors := ["Ronald A. Howard"], year := 1966, venue := "IEEE Transactions on Systems Science and Cybernetics 2(1), 22–26",
    url := "https://doi.org/10.1109/TSSC.1966.300074",
    note := "Information is valued by its effect on decisions and their consequences under uncertainty.",
    topic, view := viewId, question := "When would a decision maker pay for a better forecast?",
    anchors := ["worlds-as-history-search", "uneven-quantum-fidelity"] }

private def robust : Paper :=
  { id := "lempert-popper-bankes-2003", title := "Shaping the Next One Hundred Years: New Methods for Quantitative, Long-Term Policy Analysis",
    authors := ["Robert J. Lempert", "Steven W. Popper", "Steven C. Bankes"], year := 2003, venue := "RAND · MR-1626-RPC",
    url := "https://www.rand.org/pubs/monograph_reports/MR1626.html",
    note := "Robust decision making compares strategies across plausible futures under deep uncertainty.",
    topic, view := viewId, question := "Can an ensemble guide a decision without identifying the actual future?",
    anchors := ["worlds-as-history-search"] }

private def fidelity : Paper :=
  { id := "peherstorfer-willcox-gunzburger-2018", title := "Survey of Multifidelity Methods in Uncertainty Propagation, Inference, and Optimization",
    authors := ["Benjamin Peherstorfer", "Karen Willcox", "Max Gunzburger"], year := 2018, venue := "SIAM Review 60(3), 550–591",
    url := "https://doi.org/10.1137/16M1082469",
    note := "The surveyed methods combine models of differing cost and fidelity for a specified output.",
    topic, view := viewId, question := "When can inexpensive surrogates carry most of the modeling work?",
    anchors := ["worlds-as-history-search", "uneven-quantum-fidelity"] }

private def paradox : Paper :=
  { id := "barta-2024", title := "The Grabby Alien Observer Paradox: An Anthropic Dilemma regarding the Grabby Alien Hypothesis",
    authors := ["Walter Barta"], year := 2024, venue := "Manuscript · PhilPapers",
    url := "https://philpapers.org/rec/BARTGA-19",
    note := "The observer paradox and its proposed simulation response depend on how observers are counted and sampled.",
    topic, view := viewId, question := "Does a universe dominated by expanding domains also have to be dominated by observers who see them?",
    anchors := ["fermi-question", "matching-histories"] }

private def earliness : Paper :=
  { id := "saad-2025", title := "Cosmic Earliness and Large-World Hypotheses",
    authors := ["Bradford Saad"], year := 2025, venue := "Draft first posted in 2025 · Forthcoming in The Blackwell Companion to Philosophy and the Multiverse",
    url := "https://philarchive.org/rec/SAACEA",
    note := "Section 4.3 considers ancestor simulations run by a grabby civilization as a possible explanation for apparent cosmic earliness.",
    topic, view := viewId, question := "Could an expansionist civilization's replays explain apparent earliness?",
    anchors := ["fermi-question", "matching-histories"] }

def papers : List Paper :=
  [commons, grabby, expanding, spreading, races, contact, delay, risks,
   information, robust, fidelity, paradox, earliness]

def nodes : List Node := [
  { id := "two-front-computation-window", type := .conclusion,
    article? := some "what-would-a-fast-frontier-look-like",
    title := "A frontier can receive news in time when its origin cannot act in time",
    body := "Consider two simultaneous, straight, constant-speed fronts from stationary origins in flat space. Either origin sees the other launch before the meeting only if the speeds sum to less than light speed. Each front receives warning before meeting whenever the other is subluminal. To send fresh instructions from its origin to the meeting point in time, the left front needs twice its own speed plus the right front's speed to be below light speed, even with zero processing delay.",
    epistemics := { status := .accepted, confidence := .high },
    proofs? := some [
      ⟨``Research.launchSeenBeforeMeeting, .abstraction, "Find when launch signals reach the origins before the fronts meet"⟩,
      ⟨``Research.frontierLaunchWarning, .extension, "Find when the moving frontier receives warning"⟩,
      ⟨``Research.homePlanBeforeMeeting, .extension, "Test whether an origin can send a fresh plan to the meeting point"⟩] },
  { id := "front-warning-window", type := .conclusion, article? := some "what-would-a-fast-frontier-look-like",
    title := "A light signal can outrun a front without leaving time for a reply",
    body := "For stationary endpoints in flat space, a signal and a constant-speed front leave together. A reply sent immediately in response to the receiver's first query arrives strictly before the front exactly when the front travels below one third of light speed. A delay or an earlier decision deadline can shorten the usable window.",
    epistemics := { status := .accepted, confidence := .high },
    proofs? := some [
      ⟨``Research.frontDeadline, .abstraction, "Compare an elapsed delay with the front's arrival time"⟩,
      ⟨``Research.replyBeforeFront, .extension, "Characterize when a full exchange fits before arrival"⟩] },
  { id := "grabby-origin-deadline", type := .claim,
    title := "Loud expansion can set a deadline for independent origins",
    body := "In Hanson and colleagues' model, rapid expansion into visibly changed domains suppresses new independent origins there. Conditioning on an independent origin outside those domains connects apparent earliness and a quiet sky under the model assumptions.",
    epistemics := { status := .accepted, confidence := .high },
    sources? := some [grabby.cite] },
  { id := "cosmic-expansion-fronts", type := .claim,
    title := "Expanding cosmologies can model competing fronts",
    body := "Olson models appearance and expansion in a homogeneous cosmology using a phase-transition analogue. Occupied volume and visibility depend on the assumed appearance rates, speeds and delays.",
    epistemics := { status := .accepted, confidence := .high },
    sources? := some [expanding.cite] },
  { id := "autonomous-expansion", type := .claim,
    title := "Local replication changes the scale of a launch",
    body := "Armstrong and Sandberg estimate how far a technological civilization could spread if its probes can build industry from local resources. Autonomous replication is an engineering premise of the scenario.",
    epistemics := { status := .accepted, confidence := .high },
    sources? := some [spreading.cite] },
  { id := "frontier-selection", type := .claim,
    title := "A frontier can favor strategies that propagate faster",
    body := "Hanson models travel and competition among settlements at an expanding frontier. Selection can favor strategies that leave fewer resources behind. The selection result depends on his settlement and resource model.",
    epistemics := { status := .accepted, confidence := .high },
    sources? := some [commons.cite] },
  { id := "expansion-race-resources", type := .claim,
    title := "Local investment can buy faster expansion later",
    body := "Sandberg compares early departure with building a larger resource base first. In the modeled transparent race, an initial period of local growth can improve a group's eventual reach.",
    epistemics := { status := .accepted, confidence := .high },
    sources? := some [races.cite] },
  { id := "stale-contact-evidence", type := .claim,
    title := "A light-delayed signal can lose predictive value",
    body := "Tan's preprint lets a sender's strategic state change while its signal travels. The two-state model makes the signal's predictive value depend on its age and the assumed transition rates.",
    epistemics := { status := .accepted, confidence := .high },
    sources? := some [delay.cite] },
  { id := "contact-game-models", type := .claim,
    title := "Small games can compare encounter policies",
    body := "Fischer and Avrashi compare decision rules using payoff structure and assumed strategic similarity. Their games offer a coarse benchmark for assessing the extra value of detailed forecasts.",
    epistemics := { status := .accepted, confidence := .high },
    sources? := some [contact.cite] },
  { id := "extraterrestrial-ai-stakes", type := .hypothesis,
    title := "An encounter with expansionist AI could carry existential stakes",
    body := "Naudé proposes that encountered civilizations may be postbiological and capable of posing existential risks. Their prevalence, motives and capabilities remain conjectural.",
    epistemics := { status := .open, confidence := .low },
    sources? := some [risks.cite] },
  { id := "forecast-decision-value", type := .claim,
    title := "The value of a forecast depends on which decisions it improves",
    body := "Howard's decision framework values information by the expected gain from choosing with it. Applied to computation, a forecast can have value if it improves the choice before a commitment. An action that is optimal across all forecast outcomes makes refinement valueless for that choice.",
    epistemics := { status := .accepted, confidence := .high },
    proofs? := some [
      ⟨``Research.binaryRefinementGain_eq, .abstraction, "Compute the value of resolving a coarse forecast into two outcomes"⟩,
      ⟨``Research.binaryRefinementWorthwhile, .extension, "Characterize when a binary refinement pays for itself before the deadline"⟩],
    sources? := some [information.cite] },
  { id := "robust-policy-comparisons", type := .claim,
    title := "Many plausible futures can expose fragile policies",
    body := "Lempert, Popper and Bankes compare alternative policies over many plausible scenarios and look for conditions under which each policy fails. The approach can guide decisions when probability estimates are disputed.",
    epistemics := { status := .accepted, confidence := .high },
    sources? := some [robust.cite] },
  { id := "frontier-forecast-budget", type := .conclusion,
    article? := some "how-much-of-a-civilization-must-we-simulate",
    title := "A frontier forecast needs both time to finish and a decision it can improve",
    body := "For simultaneous head-on fronts, onboard work must fit strictly within the local warning window at the assumed throughput. In the two-output model, the forecast must also resolve opposite preferred actions, with each weighted loss from early commitment exceeding the payoff cost. Fast observation alone establishes neither condition.",
    epistemics := { status := .accepted, confidence := .high },
    proofs? := some [
      ⟨``Research.frontierWarningDuration, .extension, "Compute the time between local warning and front contact"⟩,
      ⟨``Research.frontierForecastWorthwhile, .synthesis, "Combine the frontier deadline with the two-output forecast value test"⟩] },
  { id := "decision-sufficient-forecast", type := .conclusion,
    article? := some "how-much-of-a-civilization-must-we-simulate",
    title := "A forecast can merge outcomes that favor the same action",
    body := "In a fixed two-action decision model, splitting a coarse cell helps exactly when some finer outputs favor switching and others favor staying. The gross benefit is the smaller total probability-weighted loss from committing to either action throughout that cell. The model takes the forecast's outputs and probabilities as inputs.",
    epistemics := { status := .accepted, confidence := .high },
    proofs? := some [
      ⟨``Research.cellRefinementGain_eq, .extension, "Compute the value of splitting a coarse outcome"⟩,
      ⟨``Research.cellRefinementPositive, .extension, "Characterize when the split has positive decision value"⟩] },
  { id := "forecast-fidelity", type := .claim,
    title := "Coarse models can cover most scenarios before refinement",
    body := "Multifidelity methods use inexpensive models when they adequately approximate a quantity of interest, with higher fidelity where it improves the result. For a civilizational forecast, that quantity could be the time to autonomous off-world industry. Whether a surrogate is reliable for that purpose is open.",
    epistemics := { status := .accepted, confidence := .high },
    sources? := some [fidelity.cite] },
  { id := "competition-observer-gap", type := .objection,
    title := "Forecast runs need a separate accounting of observers",
    body := "Barta's objection to grabby aliens depends on who populates the expanded domains and how observers are sampled. Likewise, forecasting runs would affect an evidence-conditioned census only to the extent that they execute qualifying observer histories. Many continuations of one computed past require separate accounting of the past and the continuations.",
    epistemics := { status := .accepted, confidence := .high },
    sources? := some [paradox.cite] },
  { id := "forecast-decision-proximity", type := .hypothesis,
    title := "Inhabitants of a forecast might cluster near a decision it serves",
    body := "A forecaster might concentrate detailed runs around events that bear on a particular decision. This could concentrate matching observers there if the runs contain conscious minds and the sampling rule gives those periods extra weight. Ordinary history can also put observers near important decisions of their own. No difference in expected timing has been established.",
    epistemics := { status := .open, confidence := .low,
                    cruxes? := some ["Which periods would someone outside the world run in detail, and how often would observers like us see those periods under ordinary development?"] } },
  { id := "early-replay-census", type := .conclusion, article? := some "why-arent-we-in-the-populated-era",
    title := "Replay can make early observations typical only by covering the census deficit",
    body := "In a finite census with original early mass E, original mature mass M, and replay mass R only in the early group, the early group has a strict majority exactly when R exceeds M − E. Originals are the compared source histories outside the replays. If M exceeds positive E and replay achieves that majority, the replay share within the early group exceeds (M − E) / M. A bound on eligible replay mass can rule out a replay majority in that census.",
    epistemics := { status := .accepted, confidence := .high,
                    premises? := some "The census is finite, uses one observer-measure rule, and counts replay only in the early group. The mature-to-early ratio and eligible yield are open.",
                    empiricalSupport? := some "Available observations do not establish either a population of mature extraterrestrial observers or a count of eligible replay histories." },
    proofs? := some [
      ⟨``Research.earlyReplayThreshold, .extension, "Find the replay mass needed for an early majority"⟩,
      ⟨``Research.earlyReplayBudgetLimit, .extension, "Rule out a replay majority with a binding resource ceiling"⟩,
      ⟨``Research.earlyReplaySimulatedFloor, .extension, "Bound the simulated share among early histories"⟩,
      ⟨``Research.affordableReplayMajority, .synthesis, "Test budget, native-trial savings, and an early majority on the same replay batch"⟩] },
  { id := "growing-census-youngness", type := .conclusion, article? := some "why-arent-we-in-the-populated-era",
    title := "A growing population can make long-lived sites look young in a snapshot",
    body := "If all earlier sites survive and total site count grows by at least a factor g each step, the share of sites at least k steps old is at most 1/g^k. A common reporting cutoff can also favor fast reports by admitting them from more recent, larger cohorts. These are finite census effects under specified weighting and cutoff rules.",
    epistemics := { status := .accepted, confidence := .high },
    proofs? := some [
      ⟨``Research.growingCensusAgeBound, .abstraction, "Bound the old-site fraction under sustained growth"⟩,
      ⟨``Research.delayedReportCutoff, .abstraction, "Compute the effect of differing reporting delays"⟩,
      ⟨``Research.delayedReportReversal, .extension, "Show when delay reverses a per-trial majority"⟩] },
  { id := "replay-yield-ceiling", type := .conclusion, article? := some "why-arent-we-in-the-populated-era",
    title := "A uniform replay yield cap can rule out an early majority",
    body := "If work in each generation contracts by a common factor q below one and newly counted early replay mass per unit of work is uniformly bounded, the starting work divided by one minus q, multiplied by that yield ceiling, bounds all finite replay censuses. If this maximum does not exceed the original mature-to-early deficit, early observations cannot take a strict majority.",
    epistemics := { status := .accepted, confidence := .high },
    proofs? := some [
      ⟨``Research.cumulativeReplayYield, .synthesis, "Convert a cumulative work ceiling to an eligible replay ceiling"⟩,
      ⟨``Research.contractingReplayCannotDominate, .synthesis, "Rule out a strict early majority with a replay yield cap"⟩] },
  { id := "earliness-and-replay", type := .hypothesis,
    title := "An expansionist civilization could replay its pre-expansion era",
    body := "Saad considers an early grabby civilization that replays parts of its ancestry. Such replays could help explain why simulated inhabitants see cosmic earliness and no grabby phase. Using this as an origin explanation requires an allocation policy that runs the replays, conscious observers whose evidence matches ours, and a census comparing them with competing sources of the same evidence.",
    epistemics := { status := .open, confidence := .low },
    sources? := some [earliness.cite, paradox.cite] },
  { id := "competitive-forecasting", type := .hypothesis,
    title := "Expansion under delayed information may reward simulating potential rivals",
    body := "An incumbent that must commit resources before getting fresh observations could simulate many futures for a civilization approaching autonomous off-world industry. Very large compute budgets are plausible if the best forecasts materially improve high-stakes choices before the deadline. Those resources could also buy observation, local industry or expansion. Latency makes local decision-making and computing worth considering alongside computation at established hubs.",
    epistemics := { status := .open, confidence := .low,
                    premises? := some "The forecast must arrive before commitment, improve a consequential decision, and beat alternatives at its estimated cost. The required fidelity and observer yield are unknown.",
                    empiricalSupport? := some "There is no observed extraterrestrial forecast or expansion race. The argument draws on decision theory and conditional expansion models.",
                    cruxes? := some [
                      "Which evidence of a rival is available before commitments become irreversible?",
                      "Does additional model fidelity improve decisions enough to beat coarse ensembles, waiting or robust choices?",
                      "Can simulations produce usable results before the decision is due?"] },
    sources? := some [grabby.cite, delay.cite, information.cite, Literature.hierarchy.cite] }
]

def edges : List Edge := [
  { id := "two-front-window-refines-front-warning",
    «from» := "two-front-computation-window", to := "front-warning-window", type := .explains },
  { id := "two-front-window-informs-competitive-forecasting",
    «from» := "two-front-computation-window", to := "competitive-forecasting", type := .explains,
    note? := some "Planners at the origin and on the frontier face different information and computation deadlines." },
  { id := "front-warning-illustrates-grabby-deadline",
    «from» := "front-warning-window", to := "grabby-origin-deadline", type := .explains },
  { id := "front-warning-constrains-competitive-forecasting",
    «from» := "front-warning-window", to := "competitive-forecasting", type := .explains,
    note? := some "A short warning window can rule out waiting for a reply. Forecasting still needs usable inputs and a decision it can improve." },
  { id := "grabby-deadline-explains-quiet-sky",
    «from» := "grabby-origin-deadline", to := "fermi-question", type := .explains },
  { id := "cosmic-fronts-inform-grabby-deadline",
    «from» := "cosmic-expansion-fronts", to := "grabby-origin-deadline", type := .supports },
  { id := "autonomous-expansion-informs-race-resources",
    «from» := "autonomous-expansion", to := "expansion-race-resources", type := .supports },
  { id := "frontier-selection-informs-race-resources",
    «from» := "frontier-selection", to := "expansion-race-resources", type := .explains },
  { id := "expansion-race-informs-competitive-forecasting",
    «from» := "expansion-race-resources", to := "competitive-forecasting", type := .supports,
    note? := some "Forecasts and industrial investment can draw on the same scarce resources." },
  { id := "grabby-deadline-informs-competitive-forecasting",
    «from» := "grabby-origin-deadline", to := "competitive-forecasting", type := .explains,
    note? := some "Expansion supplies a reason for urgency. The benefit from forecasting another civilization is a separate conjecture." },
  { id := "stale-evidence-informs-competitive-forecasting",
    «from» := "stale-contact-evidence", to := "competitive-forecasting", type := .explains,
    note? := some "Signal age can create demand for forecasting and limit the value achievable from existing data." },
  { id := "ai-stakes-inform-competitive-forecasting",
    «from» := "extraterrestrial-ai-stakes", to := "competitive-forecasting", type := .supports },
  { id := "competitive-forecasting-depends-on-decision-value",
    «from» := "competitive-forecasting", to := "forecast-decision-value", type := .«depends-on» },
  { id := "forecast-decision-proximity-needs-observers",
    «from» := "forecast-decision-proximity", to := "competition-observer-gap", type := .«depends-on» },
  { id := "competitive-forecasting-motivates-decision-proximity",
    «from» := "competitive-forecasting", to := "forecast-decision-proximity", type := .explains,
    note? := some "A consequential choice gives a reason to spend compute on particular periods only if resolving those periods improves the choice." },
  { id := "contact-games-inform-forecast-fidelity",
    «from» := "contact-game-models", to := "forecast-fidelity", type := .supports },
  { id := "robust-policies-inform-forecast-fidelity",
    «from» := "robust-policy-comparisons", to := "forecast-fidelity", type := .supports },
  { id := "frontier-forecast-uses-two-front-deadline",
    «from» := "frontier-forecast-budget", to := "two-front-computation-window", type := .«depends-on» },
  { id := "frontier-forecast-uses-decision-value",
    «from» := "frontier-forecast-budget", to := "forecast-decision-value", type := .«depends-on» },
  { id := "frontier-forecast-informs-competition",
    «from» := "frontier-forecast-budget", to := "competitive-forecasting", type := .explains },
  { id := "sufficient-forecast-instantiates-decision-value",
    «from» := "decision-sufficient-forecast", to := "forecast-decision-value", type := .explains },
  { id := "sufficient-forecast-constrains-model-fidelity",
    «from» := "decision-sufficient-forecast", to := "forecast-fidelity", type := .explains },
  { id := "forecast-fidelity-constrains-competitive-forecasting",
    «from» := "forecast-fidelity", to := "competitive-forecasting", type := .explains,
    note? := some "Surrogates can make large ensembles cheap and reduce the incentive to model detailed histories." },
  { id := "forecast-fidelity-informs-quantum-fidelity",
    «from» := "forecast-fidelity", to := "uneven-quantum-fidelity", type := .explains,
    note? := some "A forecast target and an inhabitant's accessible responses are distinct requirements on fidelity." },
  { id := "competitive-forecasting-alternates-with-historical-substitution",
    «from» := "competitive-forecasting", to := "historical-substitution", type := .explains,
    note? := some "Forecasting may improve expansion decisions and still compete with expansion for resources." },
  { id := "competitive-forecasting-explains-history-search",
    «from» := "competitive-forecasting", to := "worlds-as-history-search", type := .explains },
  { id := "observer-gap-qualifies-competitive-forecasting",
    «from» := "competition-observer-gap", to := "competitive-forecasting", type := .explains,
    note? := some "The motive for modeling a rival and the production of qualifying observers require separate arguments." },
  { id := "observer-gap-depends-on-matching-histories",
    «from» := "competition-observer-gap", to := "matching-histories", type := .«depends-on» },
  { id := "observer-gap-uses-checkpoint-savings",
    «from» := "competition-observer-gap", to := "checkpoint-savings", type := .«depends-on»,
    note? := some "Sharing work can change how many times a shared past is executed. Observer weight still needs a convention." },
  { id := "early-replay-census-prices-earliness-replay",
    «from» := "early-replay-census", to := "earliness-and-replay", type := .explains },
  { id := "early-replay-census-uses-matching-histories",
    «from» := "early-replay-census", to := "matching-histories", type := .«depends-on» },
  { id := "growing-census-qualifies-earliness-replay",
    «from» := "growing-census-youngness", to := "earliness-and-replay", type := .«alternative-to»,
    note? := some "A census of growing settlements can favor local youth without generating artificial histories." },
  { id := "growing-census-informs-stale-contact",
    «from» := "growing-census-youngness", to := "stale-contact-evidence", type := .explains },
  { id := "replay-yield-depends-on-cumulative-work",
    «from» := "replay-yield-ceiling", to := "cumulative-reproduction-work", type := .«depends-on» },
  { id := "replay-yield-depends-on-early-census",
    «from» := "replay-yield-ceiling", to := "early-replay-census", type := .«depends-on» },
  { id := "earliness-replay-depends-on-observer-gap",
    «from» := "earliness-and-replay", to := "competition-observer-gap", type := .«depends-on» },
  { id := "earliness-replay-depends-on-grabby-deadline",
    «from» := "earliness-and-replay", to := "grabby-origin-deadline", type := .explains,
    note? := some "An independent-origin deadline constrains when sources arise. An earliness comparison also depends on how many mature observers and replay inhabitants enter the census." }
]

def view : View :=
  { id := viewId, title := "Interstellar Competition and Simulation",
    description := "Expansion fronts, stale observations and the conditions under which modeling a potential rival could change a decision.",
    nodes := nodes.map (·.id) ++
      ["fermi-question", "worlds-as-history-search", "historical-substitution",
       "uneven-quantum-fidelity", "matching-histories", "checkpoint-savings"] }

def frontierView : View :=
  { id := "what-would-a-fast-frontier-look-like", title := "What Would a Fast Frontier Look Like?",
    description := "Visibility, arrival and the window for a conversation before a front reaches us.",
    nodes := ["fermi-question", "front-warning-window", "two-front-computation-window", "grabby-origin-deadline",
      "cosmic-expansion-fronts", "stale-contact-evidence", "competitive-forecasting"] }

def forecastView : View :=
  { id := "how-much-of-a-civilization-must-we-simulate",
    title := "How Much of a Rival Must We Simulate?",
    description := "What makes a forecast worth refining, and whether we could recognize a world run for that purpose.",
    nodes := ["front-warning-window", "two-front-computation-window", "frontier-forecast-budget",
      "competitive-forecasting", "forecast-decision-value",
      "decision-sufficient-forecast", "forecast-fidelity", "robust-policy-comparisons",
      "competition-observer-gap", "forecast-decision-proximity"] }

def earlinessView : View :=
  { id := "why-arent-we-in-the-populated-era", title := "Why Aren’t We in the Populated Era?",
    description := "The conditions under which replay can make a civilization's early stage typical.",
    nodes := ["grabby-origin-deadline", "earliness-and-replay", "early-replay-census",
      "replay-yield-ceiling", "cumulative-reproduction-work", "growing-census-youngness",
      "stale-contact-evidence", "matching-histories",
      "competition-observer-gap", "competitive-forecasting"] }

end Research.InterstellarCompetition
