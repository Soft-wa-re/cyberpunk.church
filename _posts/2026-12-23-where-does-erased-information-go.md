---
layout: post
title: "Where Does Erased Information Go?"
section: "What survives, and what reproduces?"
argument_graph: epistemic-map
argument_graph_view: where-does-erased-information-go
tags:
  - Worked model
---

A screen displays a zero or a one. After a reset it shows zero either way. What happened to the value that was there before?

In a reversible world, [the reset has to leave the old value somewhere outside the screen](#argument-map?node=visible-reset-memory){:.mapped-claim}.

Connect the screen to an unseen blank register and swap them. The screen shows zero and the hidden register holds the old value. A second swap recovers it. Starting with a one in the hidden register would make the same operation display one. The blank register is what makes this particular preparation work as a reset.

## How much has to remain?

A complete reversible update can reach every complete output, including ones with a one on the screen. A visible rule that always outputs zero therefore works on particular preparations, such as a screen paired with a blank register.

For a screen of *n* bits, allow all input patterns and always reset the screen to zero. Undoing the reset must distinguish all 2<sup>n</sup> inputs from the hidden state alone, so at least *n* hidden bits are needed. A swap with a blank *n*-bit register reaches that bound. A heat, energy, or time estimate takes a separate physical model. [Bennett on logical reversibility](https://www.cs.princeton.edu/courses/archive/fall06/cos576/papers/bennett73.html)

If our complete dynamics is reversible, apparent erasure in our world tells us that we have stopped following part of its state. To [work backward from the blank screen]({{ '/can-you-simulate-a-world-backward/' | relative_url }}), we would need access to what took the record. The blank screen cannot tell us where to look.
