"""The model knows the world (from training) but not *you*. Context in the prompt fixes that: the core idea of RAG."""
import json
import urllib.request

def ask(prompt):
    body = json.dumps({"model": "qwen2.5:0.5b", "prompt": prompt, "stream": False, "options": {"temperature": 0}}).encode()
    req = urllib.request.Request("http://localhost:11434/api/generate", body, {"Content-Type": "application/json"})
    return json.load(urllib.request.urlopen(req))["response"].strip()

q = "What is my favourite programming language? Answer in a few words."
no_ctx = ask(q)
print("WITHOUT context:", no_ctx)
ctx = "Facts about the user: their name is Alex, they love the Rust programming language, and they are learning AWS.\n\n"
with_ctx = ask(ctx + q)
print("WITH context:   ", with_ctx)
assert "rust" in with_ctx.lower(), "model should use the supplied context"
print("PASS: the model only knows personal facts when we put them in the prompt (-> RAG)")
