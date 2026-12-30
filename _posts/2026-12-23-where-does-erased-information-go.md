---
layout: post
title: "Where Does Erased Information Go?"
section: "What Has to Exist?"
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

## What if the screen is the wall of a laboratory?

Photograph a mark on the wall, send a copy to another lab and paint over the mark. The second lab can still tell us where it was. Light that escaped through the window may hold another record. [Quantum Darwinism]({{ '/research/blume-kohout-zurek-2006/' | relative_url }}) asks how many separate pieces of the environment can each tell us much the same thing. One accessible trace can defeat an attempt to merge two pasts.

There’s a subtlety in counting those traces. Scatter fresh light from the mark and each photon can acquire information about it. Make a thousand copies of a single **blurry** photograph and every copy may have the same blur. Treating them as a thousand independent witnesses would make us far too sure. The [estimate for separate fragments](#argument-map?node=fragment-records){:.mapped-claim} assumes their states factor once we specify the alternative.

In the [quantum eraser]({{ '/the-architecture-of-many-worlds/' | relative_url }}#what-counts-as-a-record), reading a tag in a new basis lets us sort the clicks into complementary patterns. Painting over a log after the fact won’t do that. Let even one perfect path record escape untouched and sorting on the remaining tag alone cannot restore those fringes. A host that stops tracking a record must still reckon with what the record did to the experiment.
