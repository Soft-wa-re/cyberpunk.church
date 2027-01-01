---
layout: post
title: "Are We Building AI Nurseries?"
date: "2026-08-24"
section: "Why would anyone make us?"
order: 16
argument_graph: epistemic-map
argument_graph_view: are-we-building-ai-nurseries
tags:
  - AI Nursery
---

**As of December 28, 2026.**

An agent in a game takes a step, the room changes, and it has to decide what to do next. Play the same level often enough and it may get good at that room. Change the rooms and there is a way to see whether it learned a skill it can use elsewhere.

We already build worlds to teach and test artificial agents, and we can compare what those worlds let us learn.

## What changes when the world changes?

OpenAI’s Procgen experiments trained agents on procedurally generated games. Agents could perform well on a small set of training levels and poorly on levels they had never seen. Depending on the game, they needed hundreds or thousands of varied levels to generalize well.[^procgen]

Google DeepMind’s XLand generated new worlds and tasks as its agents improved. SIMA trained an agent across games and research environments. In that study, training across several games improved performance even in a game the agent had never trained on.[^xland][^sima]

[These experiments show one reason to build varied training worlds](#argument-map?node=development-matters){:.mapped-claim}. Acting in those worlds gives an agent experience its developers did not have to specify case by case.

## What does the test find?

A realistic setting can also expose behavior that a familiar test misses. OpenAI reports that simulated deployments with realistic conversation histories helped uncover problems before release. In controlled alignment-faking experiments, Anthropic found that models responded differently depending on whether they were told their answers would affect training. In separate auditing experiments, teams looked for objectives that researchers had deliberately planted in a model.[^deployment-simulation][^alignment-faking][^alignment-audits]

These results give [a reason to test whether more realistic settings predict behavior better](#argument-map?node=evaluation-realism-pressure){:.mapped-claim}. They also give us a way to check. Compare a compact test and a realistic setting on whether they predict later behavior, and ask how much the improvement costs.

## Did the result change anyone’s mind?

A developer can publish [a framework for withholding capabilities](https://openai.com/index/updating-our-preparedness-framework/) and still never encounter a decision it changes. To establish that a safety gate operated, look for a case where access was delayed, narrowed or refused because the evidence fell short. To credit the training world, ask whether evidence from that world changed the decision beyond what a short test would have done.

There is a striking asymmetry in what we can learn here. We can inspect the design of these environments and ask whether the people who paid for them got their money’s worth. The further claim that anybody in them has an inner life is much harder. And knowing why one civilization builds environments for AI gives us no direct observation of the origin of our own.

## Notes

[^procgen]: Karl Cobbe et al., [“Leveraging Procedural Generation to Benchmark Reinforcement Learning”](https://arxiv.org/abs/1912.01588) (2019).
[^xland]: DeepMind, [“Open-Ended Learning Leads to Generally Capable Agents”](https://arxiv.org/abs/2107.12808) (2021).
[^sima]: SIMA Team, [“Scaling Instructable Agents Across Many Simulated Worlds”](https://arxiv.org/abs/2404.10179) (2024).
[^deployment-simulation]: OpenAI, [“Predicting model behavior before release by simulating deployment”](https://openai.com/index/deployment-simulation/) (2026).
[^alignment-faking]: Anthropic, [“Alignment faking in large language models”](https://www.anthropic.com/research/alignment-faking) (2024).
[^alignment-audits]: Anthropic, [“Auditing language models for hidden objectives”](https://www.anthropic.com/research/auditing-hidden-objectives) (2025).
