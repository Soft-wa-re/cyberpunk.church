---
---
A common sampler draws successive bits from conditional probabilities. Bravyi, Gosset and Liu instead [advance a sample through circuit prefixes](#argument-map?node=sampling-cost){:.mapped-claim}. At a gate, leave untouched bits fixed and resample the bits it acts on using amplitudes for the new prefix. Unitarity preserves the marginal for the untouched bits. The paper also considers adaptive measurements.

This is useful when the required amplitudes are cheaper to obtain than large marginal sums. An intermediate sample is working memory. Publishing it as an inhabitant’s permanent observation changes the task and may require an actual measurement in the model.

**Open question.** Can two adaptive experiments reuse prefix contractions without treating temporary samples as shared physical facts?
