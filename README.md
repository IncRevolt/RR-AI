<!-- RR AI content version 1.4 · pairs with llms-rr-ai-help-desk.txt v1.4 · LOCKSTEP: change one, change both, keep versions equal · revised 2026-12-02 -->
# RR AI — a private AI that runs on your own machine

**Version:** 1.0.0

From [Renewable Revolt](https://renewablerevolt.org), a veteran-owned 501(c)(3) nonprofit.

---

## What it is

### Local AI vs. the AI you're used to

The free AI on your phone or browser runs on massive hardware in a company's data center.  It's fast and knows a little about everything — but every word you type travels over the internet to that company, you're rate-limited ("come back later"), and it can change or disappear whenever they decide.  Most importantly... you're not their customer.  You're their product.  You hand over your personal information, preferences and telemetry in exchange for use of their models.  They use it & sell it.

Your private AI runs entirely on **your** machine.  Nothing you type ever leaves the box.  No account, no sign-in, no monthly fee, no limits, and it keeps working with the internet unplugged.  The trade-off is honest: it's a smaller, hand-tuned model on modest hardware, so it's slower and not as encyclopedic as a giant cloud model.

This is AI that you control, rather than AI that is "collecting" on you while you use it.  The trade-off is that it's slightly slower, and that it isn't a "frontier model."  This is a pickup truck, not a supercar.  Capable, trustworthy, not setting records.  And you own it... you're not leasing it.

### What it's great at

- **Anything private or sensitive** — personal finances, medical notes, legal letters, journaling, business records, passwords you're organizing.  The stuff you should never paste into a free cloud chatbot.
- **Organizing mailing labels** — for invitations, Christmas cards, and the like.  You don't have to send your family and friends' names and addresses to a cloud AI just to fix the formatting.
- **Editing your photos** — edit out that dork who photo-bombed your otherwise-perfect vacation photo, without putting your family's faces into cloud AI.
- **Reading your documents and photos** — summarize a contract, pull the numbers off a receipt, explain a form.  Offline, on your machine.
- **Everyday writing** — drafting and rewriting emails, summarizing long text, brainstorming, explaining a concept in plain words.
- **A repetitive task** — like cleaning up a long, messy spreadsheet row by row.  On a rate-limited subscription you'd run out of tokens.
- **Coding help** — a private pair-programmer.
- **Making images** — private, unlimited, no subscription.
- **Working up a new logo or image** — use the almost-as-good local image generator to refine your prompt, then "one-shot" the final through a frontier model like Google's Nano Banana.
- **Working with no internet** — on a plane, in a cabin, anywhere.
- **Using it as much as you want** — no message caps, ever.
- **Fewer opinions, fewer refusals.**
- **No risk of your email account getting suspended.**

### When to reach for a cloud AI instead

Your private AI is powerful, but it isn't the right tool for everything.  Use a web-connected AI (the chat page suggests a private one, **duck.ai**) when you need:

- **Today's news or anything recent** — your local AI is offline and has no live web.  It doesn't know what happened this week.
- **The hardest reasoning or math**, or deep niche expertise, where you need maximum accuracy.
- **A giant document** all at once — very long files can exceed what the local model holds in mind.
- **An answer in two seconds** — a photo or document read here takes a minute or two.  That's the cost of keeping it private and on your hardware.

---

## The part that sounds too good to be true

Here's the whole argument for why we do this.

You can find a perfectly good, used 8 GB AMD card for around $50.  Search for these: RX 470 8GB, RX 570 8GB, RX 580 8GB.  Thousands of available cards, in working condition.  Pair that with RR Turbo — our lean, de-bloated Windows — and that card runs our flagship, Bonsai 2 27B: a serious private AI, with vision.  To run that *same model* on a standard Windows machine, you'd need around **10 GB** of graphics memory, because the stock OS quietly holds a couple of gigabytes for animations, the browser, and background apps.  At the low end, 10 GB means something like a used **RTX 3080 — roughly $500.**

Same model.  Same work.  One-tenth the card.

The expensive card is *faster* — we won't pretend otherwise, and a $500 GPU will always out-run a $50 one.  But **access** to a private 27-billion-parameter AI shouldn't cost ten times what it has to, and on a machine we've tuned, it doesn't.

One straight word on that $500 figure: we build and test on RR Turbo, not stock Windows, so the 10 GB number is our confident estimate, not a bench result.  On a standard Windows machine, download it and see — and if your card comes up short, **RR Turbo is guaranteed to get it running.**

This was already free — it's not proprietary; we don't pretend to know how to train models.  We simply selected the models that offer the best combination of capabilities + fit, and carried the license that allows us to pass them along.

We believe in open source software, extending the life of electronics, right to repair, and not spending more money than you need to.  This is the perfect example.  A machine running our RR Turbo OS lets a $50 card do a $500 card's job.  We think that's pretty awesome.

And if it all sounds good but a little intimidating — the extracting, the launchers, the card-shopping — that's fine.  **We'll build you the machine, tuned and ready.**

---

## You won't have to do this alone

The best part: point any AI assistant at **[our help-desk guide](https://renewablerevolt.org/ai.html)** and it can walk you through every step — the Fit Check analysis, downloading and installing, troubleshooting, even customizing your stack.  We wrote that guide *for the AI*, so it can give you confident, accurate help with RR AI from start to finish.  Hand it the link and ask.

---

## Download & set it up

There are two releases today, and two more planned.  The bigger your machine's graphics card, the more it runs — the full model × machine matrix is in [`docs/stack.html`](docs/stack.html), and what's in each release is listed in its **release notes**.

| Release | On RR Turbo, for a card with | On standard Windows, for a card with | What it does |
|---|---|---|---|
| **4–6 GB** | 4–6 GB | 6 GB | Private chat + image generation — the entry stack (one launcher). |
| **8–12 GB** | 8–12 GB | 10–12 GB | Adds the flagship **Bonsai 2 27B with vision** — reading images & documents — plus a coding assistant and more image styles (two launchers; the bigger card reads images faster and handles longer documents). |

Those card sizes are the point of the section above: on RR Turbo an **8 GB** card runs the flagship; on a standard Windows setup the same job needs about **10 GB**, because the OS holds the difference.

*Planned, and listed here when they ship: an **image-only** edition for 2–3 GB cards, and a **large-model** stack for 24 GB+ cards.*

### Opens in LibreWolf — keep it out of your main browser

RR AI is designed to open in LibreWolf — a fast, private, open-source browser.  We recommend installing it — and keeping your AI chats and images out of your everyday browser.  Easier to organize, less cluttered, and LibreWolf gives you a little more "headroom" for longer chat conversations.  **Install it ([librewolf.net](https://librewolf.net))** before first launch and the AI opens there automatically.  Without it, the AI falls back to your default browser.

### Install

1. On the release page, download **all** the `.7z` parts (`…7z.001`, `.002`, …).
2. Right-click the `.001` part → 7-Zip → **Extract** to `C:\Users\Public\` (this recreates `C:\Users\Public\RenewableRevolt\`).
3. Double-click the **launcher** for your release — it opens the AI in your browser.  Pick by your card's VRAM, not its brand: the launchers run on any modern GPU.  (Vulkan runs great on NVIDIA.  This product is designed to work on all GPUs.  CUDA does have a slight speed edge, but Vulkan is universal: AMD, Intel, Nvidia all can run it.)

Only one model runs at a time — each launch shuts the previous one down first, so the graphics card is never overloaded.  If SmartScreen warns on a launcher the first time, choose **More info → Run anyway**.

### Not sure which release? Check first.

If you don't know your card or which release fits, run **RR AI Fit Check** — a tiny read-only tool that reads your graphics card and tells you your tier, on RR Turbo *and* on standard Windows.  It's the honest first step.

---

## How to use it

### How to write a good prompt (works with any AI)

Most people get weak answers because they give weak prompts.  A few habits fix that:

1. **Say exactly what you want** — the task, and what a good result looks like.
2. **Give it the material** — paste the text or the document.  Don't make it guess.
3. **Name the format** — "a 5-bullet summary," "a polite 3-sentence email," "a table."
4. **Set the audience and tone** — "explain it like I'm new to this," "keep it formal."
5. **One job at a time** — break a big task into steps.  Smaller, focused asks get sharper answers, especially on a local model.
6. **Fix it in rounds** — if the first draft is off, tell it what to change ("shorter," "more formal," "you missed the deadline").  Don't start over.

**Weak:** "write about dogs."
**Strong:** "Write a warm, 100-word paragraph for my pet-sitting flyer about why golden retrievers are great with kids.  Simple, friendly language."

The second one gets a usable answer the first time.

### Tips for your RR machine

- **Pick the right model for the job.**  *Quick* is fastest for everyday chat.  *Assistant + Vision* is the deep one that reads images and documents.  *Coding* is for code.
- **For photos and documents, ask one image, one clear question** — it's faster and more accurate than a pile of files with no instructions.
- **Give it a moment.**  A vision read takes a minute or two — that's normal for a private model on your own hardware.
- **Keep the private stuff here.**  That's the whole point.  Finances, health, personal records — this is where they belong.

### Bring your own model

Our smallest model is 8B-class, and the stack is just open-source parts — so if you want to run a different model, you can.  The models live in `C:\Users\Public\RenewableRevolt\models`; drop a compatible `.gguf` in, point a launcher line at it, and it runs.  Pick one sized to your card's memory.  The full how-to — folder layout, the launcher pattern, how to have an AI rewrite a launcher to add your model — is in the guide.

### One honest note

Every AI — cloud or local, big or small — can sound confident and still be wrong.  **Check anything that matters** (a date, a dollar figure, a medical or legal detail) before you act on it.  Your private AI is a sharp, capable assistant, not an oracle — and its real superpower isn't being the smartest model in the world, it's being the one that **never shares your business with anyone.**

---

## This is the Renewable Revolt

Everything here points the same direction.  We take components that others write off as obsolete and make them useful again — recycling by **repurposing**, not shredding.  We clear the bloat and the surveillance, because stripping out the processes that are spying gives you back speed and performance.  We share our research for free, because open-source AI should belong to everyone — not only the people who can afford a data center's worth of hardware.  We match hardware to what you actually need, so you don't overpay for power you'll never use.  And we put a private, capable AI in your hands — on a machine you own and can upgrade yourself — because self-reliance and the right to repair are worth more than any subscription.

That's the work.  Be part of the Revolt.

**Recover.  Revive.  Redeploy.**

---

*Model payloads ship as the sliced Release assets, never in git — which models are in which release is in each tier's **release notes**, and launcher-by-launcher differences are in [`docs/TIER-DIFFERENCES.md`](docs/TIER-DIFFERENCES.md).  Keeping the machine's OS current is a separate tool, the **rr-turbo-update** repo.*

## License

[Apache License 2.0](LICENSE) — © 2026 Renewable Revolt, Inc.  "Renewable Revolt", "RR Turbo", and "RR AI" are trademarks of Renewable Revolt, Inc.  Bundled third-party models remain under their own licenses (linked from the matrix).
