# PINNED — Ethics, consent & data plan for studies with real users

Status: open — clarify before any study with real course creators.
Raised: 2026-11-04

## Why this matters

The thesis measures teacher/instructor outcomes (acceptance rate, edit rate, interventions,
trust, perceived control, time saved). Those come from real people using Ogun, so the study
handles personal data and interaction logs. Clarify the rules before collecting data, or the
data may be unusable for the thesis.

## To find out

- [ ] Does HHU (Faculty of Mathematics and Natural Sciences / Department of Computer Science) require
      ethics review for a user study in an MSc thesis? Ask the supervisor (Prof. Kollmann) first.
- [ ] Consent: informed consent form for participants (purpose, what's logged, retention,
      withdrawal, anonymisation).
- [ ] GDPR: legal basis, data minimisation, pseudonymisation of interaction logs and
      `GenerationRun` data, storage location, deletion date.
- [ ] Role conflict: the participants are also (future) Medivio/Ogun customers or colleagues, and the
      researcher also owns the product. Keep study data separate from product analytics, and
      state the conflict of interest in the thesis.
- [ ] Ogun has no authentication yet (`M-SEC` is design only): decide how participant identity is
      linked to runs without exposing data (open endpoints!).
- [ ] Source material: copyright/licence of the source documents participants upload.
- [ ] Third-party AI providers (Gemini, OpenAI): participant content is sent to them. Cover this
      in consent and check the providers' data-processing terms.

## Timing

Thesis registration Nov/Dec 2026, about 6 months, target hand-in before end of March 2027.
A user study needs these approvals in place by roughly January.
