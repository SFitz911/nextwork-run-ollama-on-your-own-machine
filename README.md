# Run Ollama On Your Own Machine

> 📚 **NextWork learning project.** This is a practice project I built while working through NextWork's [Run Ollama On Your Own Machine](https://nextwork.ai/projects/d29b3139-ab79-5c60-adc3-7ab2d8545479) guide. It is part of my **Learning** portfolio and is fully separate from my production projects.

**Category:** Learning › Local LLMs (Ollama)  
**Status:** ✅ Completed

**Proof:** Official NextWork write-up: [web](https://nextwork.ai/build_a_rag_api_with_fastapi_sfitz9111/docs/d29b3139-ab79-5c60-adc3-7ab2d8545479) · [PDF](proof/run-ollama-on-your-own-machine.pdf)

## Overview

Ollama runs open-weight LLMs entirely on your own machine: no API key, no cost per token, and your data never leaves the box. I installed it, pulled the small `qwen2.5:0.5b` model, and talked to it. The guide's key lesson is that the model knows general facts but nothing about *you*, which is why RAG exists (the next project). For the secret mission, I gave the model a persona with a Modelfile system prompt.

## Summary

I installed Ollama on Linux, pulled qwen2.5:0.5b, chatted with it through the CLI and REST API, demonstrated the knowledge limitation that motivates RAG, and built the secret mission's custom persona with a Modelfile. All of it ran locally on CPU.

The checks behind this are in [`docs/verification.txt`](docs/verification.txt).

## Skills & tools

Ollama, Local LLMs, qwen2.5, REST APIs, Modelfiles, System prompts, Bash, Python

## What I built

- `setup.sh`: checks for Ollama, starts the server if needed, and pulls `qwen2.5:0.5b`.
- `chat-demo.sh`: one-shot prompts through `ollama run` and the `/api/generate` REST endpoint.
- `limitations.py`: asks the model about the user and shows it can't know, then shows that adding context to the prompt fixes it (RAG in miniature).
- `Modelfile` (secret mission): `CaptainByte`, a pirate-themed cloud tutor persona built on qwen2.5:0.5b with a system prompt and temperature.
- `persona-test.sh`: builds the persona and checks it stays in character.

## How to run

```bash
./setup.sh                      # install check + pull model
ollama run qwen2.5:0.5b         # interactive chat (type /bye to exit)
./chat-demo.sh
python3 limitations.py
./persona-test.sh               # secret mission
```

## Verification

I ran the verification command on 2026-12-02. The full output is in [`docs/verification.txt`](docs/verification.txt).

```bash
./setup.sh && ./chat-demo.sh && PATH=/workspace/nextwork-portfolio/.venv/bin:$PATH python limitations.py && ./persona-test.sh
```

---

Original project: <https://nextwork.ai/projects/d29b3139-ab79-5c60-adc3-7ab2d8545479> · Part of my NextWork Learning portfolio ([hub](https://github.com/SFitz911/nextwork-portfolio)).
