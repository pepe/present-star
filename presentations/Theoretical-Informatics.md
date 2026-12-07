title: How We Do Lectures
author: Josef Pospíšil
date: 2026/27
---

# Enter pepe

---
# How do my LLMs see me

**Curious to the point of trouble.**

- I rarely accept *“that’s just how it is.”*
- I like turning problems into systems.
- I connect ideas that probably were not introduced to each other.
- I prefer understanding over memorising.
- I will happily rebuild the whole model if one assumption looks wrong.
- I sometimes make simple things unnecessarily complicated.

And apparently I talk to AI until **both sides learn something**.

---

# Lectures are optional

You do **not** have to come.

My part of the deal:

> I will try my best to make it worth coming.

Useful, understandable —  
and hopefully entertaining.

---

# If you come…

…please let the lecture work.

- Listen to each other.
- Do not interrupt without a reason.
- Give others space to think.
- Help us keep the room focused.

This is not about silence.

It is about **attention**.

---

# Interrupt me when it matters

Something does not make sense?

**Tell me.**

A definition is unclear?  
An example seems wrong?  
I skipped a step?

Ask.

Very often, if **you** did not understand it,  
someone else did not either.

---

# Be proactive

Do not treat the lecture as a video stream.

Question things.  
Try examples.  
Challenge assumptions.  
Make connections.

Theoretical informatics is much more fun  
when we actually **think together**.

---

# There will be medals 🏅

Some achievements will earn you medals.

And some medals can be obtained **only during lectures**.

Exactly what they are for?

You will find out.

---

# One more thing…

This is the **first run of this course for me too**.

Some things will work brilliantly.

Some things probably will not.

If something needs changing, we change it.

> No worries. We’ll make it.
---
# Q&A
===
title: Formal Languages and Grammars
author: Josef Pospíšil
date: 2026-09-28
---
# Theoretical Informatics

## Formal Languages and Grammars

**EIEC4E / INFOAN1**

How can we describe representations precisely enough that a machine can process them?
---
# What can a computer read?

Suppose we receive:

```text
101101
```

What is it?

* a binary number or an identifier?
* a sequence of symbols or a message?
* valid or invalid input?
---
# Before computation

Before a machine can compute with something,

it must first have a **representation**.

And before it can process that representation,

we need rules describing what is allowed.

> Before computation comes representation.
---
# A simple alphabet

Suppose the available symbols are:

```text
Σ = {0, 1}
```

This is an **alphabet**.

It tells us which symbols may occur.

It does not yet tell us which sequences are valid.
---
# Symbols

An alphabet is a finite set of symbols.

For example:

```text
Σ = {0, 1}
```

or:

```text
Σ = {a, b, c}
```

or:

```text
Σ = {+, -, 0, 1, 2, ..., 9}
```
---
# From symbols to strings

Using:

```text
Σ = {0, 1}
```

we can form:

```text
0
1
01
110
101101
```

These are **strings** over `Σ`.
---
# String

A **string** or **word** is a finite sequence of symbols from an alphabet.

For example:

```text
w = 1011
```

over:

```text
Σ = {0, 1}
```
---
# Order matters

These strings contain the same symbols:

```text
01
10
```

but they are not the same string.

A string is a **sequence**.

Order and repetition matter.
---
# The empty string

There is also a string containing no symbols:

```text
ε
```

Its length is:

```text
|ε| = 0
```

It is called the **empty string**.
---
# Empty string vs empty language

Be careful:

```text
ε
```

is a string.

But:

```text
∅
```

is a set containing no strings.
---
# Empty string vs empty language
## contd.

So:

```text
{ε} ≠ ∅
```
---
# Length

The length of a string `w` is written:

```text
|w|
```

For example:

```text
|1011| = 4
```

and:

```text
|ε| = 0
```
---
# Concatenation

Strings can be joined.

If:

```text
u = 10
v = 011
```

then:

```text
uv = 10011
```

This operation is called **concatenation**.
---
# Concatenation and ε

The empty string behaves like an identity:

```text
wε = εw = w
```

For example:

```text
101ε = 101
```
---
# Strings of a fixed length

Let:

```text
Σ = {0, 1}
```

Then:

```text
Σ⁰ = {ε}
```

```text
Σ¹ = {0, 1}
```

```text
Σ² = {00, 01, 10, 11}
```
---
# What about Σ³?

For:

```text
Σ = {0, 1}
```

we obtain:

```text
Σ³ = {
  000, 001, 010, 011,
  100, 101, 110, 111
}
```

`Σⁿ` contains all strings of length `n`.
---
# All finite strings

We write:

```text
Σ* = Σ⁰ ∪ Σ¹ ∪ Σ² ∪ Σ³ ∪ ...
```

This is the **Kleene star**.

It contains every finite string over `Σ`.
---
# Kleene plus

Sometimes we want all **non-empty** strings:

```text
Σ+ = Σ¹ ∪ Σ² ∪ Σ³ ∪ ...
```

Therefore:

```text
Σ+ = Σ* - {ε}
```
---
# Available ≠ accepted

For:

```text
Σ = {0, 1}
```

all of these belong to `Σ*`:

```text
0
101
1111
10001
```

But our application may accept only some of them.
---
# A rule

Suppose we want:

> all binary strings ending in `01`

Then:

```text
01
101
1101
00001
```

are accepted.
---
# A rule
## contd.

But:

```text
10
111
0100
```

are not.
---
# A language

A **formal language** over an alphabet `Σ`

is a set of strings over that alphabet.

Formally:

```text
L ⊆ Σ*
```
---
# Our first language

Let:

```text
Σ = {0, 1}
```

and define:

```text
L = { w ∈ Σ* | w ends in 01 }
```
---
# Our first language
## contd.

Then:

```text
01 ∈ L
1101 ∈ L
```

but:

```text
1110 ∉ L
```
---
# Alphabet vs language

Alphabet:

```text
Σ = {0, 1}
```

Language:

```text
L = { w ∈ Σ* | w ends in 01 }
```

The alphabet tells us what symbols are available.

The language tells us which strings are accepted.
---
# Another language

Consider identifiers such as:

```text
counter
x1
student42
```

but perhaps not:

```text
42student
```
---
# Another language
## contd.

Again we have:

* an alphabet of available characters
* rules deciding which strings are valid
---
# Keep these levels separate

```text
symbol
   ↓
alphabet
   ↓
string
   ↓
language
```

Each level describes something different.
---
# A question

Suppose we want to describe a language.

We could list all valid strings.

But what if there are infinitely many?
---
# Example

There are infinitely many valid decimal numbers:

```text
0
1
12
593
1000000
...
```

We need a finite way to describe an infinite set.

One possibility is a **grammar**.
---
# Grammar as a generator

A grammar describes how valid strings can be constructed.

We write:

```text
G = (N, Σ, P, S)
```

where the four components play different roles.
---
# Terminals

`Σ` contains the **terminal symbols**.

These are symbols that can appear in the final string.

For arithmetic expressions:

```text
Σ = {0,1,2,...,9,+}
```
---
# Non-terminals

`N` contains **non-terminal symbols**.

For example:

```text
<expression>
<number>
<digit>
```

They describe intermediate syntactic structure.
---
# Production rules

`P` is a set of **production rules**.

For example:

```text
<digit> ::= "0"
          | "1"
          | ...
          | "9"
```

A rule tells us how one structure may be replaced by another.
---
# Start symbol

`S` is the **start symbol**.

It tells us where generation begins.

For example:

```text
S = <expression>
```
---
# A small grammar

```text
<expression> ::= <number>
               | <expression> "+" <number>

<number> ::= <digit>
           | <number><digit>

<digit> ::= "0" | "1" | ... | "9"
```

What strings can this grammar generate?
---
# Start with the start symbol

We begin with:

```text
<expression>
```

and repeatedly apply production rules.

This process is called a **derivation**.
---
# Deriving 12 + 7

Start:

```text
<expression>
```

Apply:

```text
<expression> ::= <expression> "+" <number>
```

giving:

```text
<expression> + <number>
```
---
# Deriving 12 + 7
## contd.

Replace the first expression:

```text
<expression> + <number>
```

with:

```text
<number> + <number>
```
---
# Deriving 12 + 7
## contd.

Expand the first number:

```text
<number><digit> + <number>
```

then:

```text
<digit><digit> + <number>
```
---
# Deriving 12 + 7
## contd.

Choose digits:

```text
1<digit> + <number>
```

then:

```text
12 + <number>
```
---
# Deriving 12 + 7
## contd.

Finally:

```text
12 + <digit>
```

and:

```text
12 + 7
```

No non-terminals remain.
---
# A derivation

We can write the whole process as:

```text
<expression>
⇒ <expression> + <number>
⇒ <number> + <number>
⇒ <number><digit> + <number>
⇒ <digit><digit> + <number>
⇒ 1<digit> + <number>
⇒ 12 + <number>
⇒ 12 + <digit>
⇒ 12 + 7
```
---
# What did the G give us?

The final result is just a linear string:

```text
12 + 7
```

But the derivation contains more information.

It tells us how the string is structured.
---
# Structure behind the string

Conceptually:

```text
        expression
        /    |    \
 expression  +   number
     |             |
   number         digit
   /   \            |
number digit        7
  |     |
digit   2
  |
  1
```

The string has **syntactic structure**.
---
# Parse tree

A **parse tree** represents the structure imposed by a grammar.

The leaves form the resulting string:

```text
12 + 7
```

The internal nodes explain how that string was constructed.
---
# Generated language

A grammar does not usually generate just one string.

It generates a whole language.

We write:

```text
L(G)
```

for the language generated by grammar `G`.
---
# Grammar and language

Grammar:

```text
G
```

is a finite description.

Language:

```text
L(G)
```

may contain infinitely many strings.

> Finite rules can describe an infinite language.
---
# Different kinds of grammar

Not every grammar has the same expressive power.

Some can describe only relatively simple languages.

Others can describe much richer structures.
---
# A map of the territory

```text
Regular
   ⊂
Context-Free
   ⊂
Context-Sensitive
   ⊂
Recursively Enumerable
```

For now, treat this as a map.

We will explore the important regions gradually.
---
# Languages and machines

There is a deep connection between languages and machines.

Approximately:

```text
Regular languages
        ↕
Finite automata
```
---
# Languages and machines
## contd.

```text
Context-free languages
        ↕
Pushdown automata
```
---
# Languages and machines
## contd.

```text
General computation
        ↕
Turing machines
```
---
# Two perspectives

So far we have asked:

> How can valid strings be generated?

This is the **grammar** perspective.
---
# Another question

Suppose someone gives us:

```text
110101
```

and asks:

> Does this string belong to our language?

Now we need something different.
---
# Recognizer

A **recognizer** receives a string and answers whether it belongs to a language.

Conceptually:

```text
input string
     ↓
 recognizer
     ↓
 yes / no
```
---
# Grammar vs recognizer

Grammar:

> How can valid strings be generated?

Recognizer:

> Given a string, is it valid?
---
# Same language, different perspective

Consider again:

```text
L = { w ∈ {0,1}* | w ends in 01 }
```

We can ask:

> How can we describe or generate strings in `L`?

or:

> How can a machine recognize whether `w ∈ L`?
---
# What must the machine remember?

Suppose symbols arrive one by one:

```text
1 1 0 1
```

To know whether the string ends in `01`,

does the machine need to remember the entire string?
---
# Perhaps not

For this language,

the machine only needs a very small amount of information.

It needs to know enough about the most recent symbols

to decide whether the final suffix is:

```text
01
```
---
# This leads somewhere

A machine with only a **finite amount of memory**

can recognize many useful languages.

Such a machine is called a:

**finite automaton**
---
# Next: Finite Automata

Next time we will ask:

> What is the simplest machine that can recognize a language?

We will turn:

```text
L = { w ∈ {0,1}* | w ends in 01 }
```

into an actual machine.
---
# Keep these distinctions

* symbol vs alphabet
* alphabet vs string
* string vs language
* `ε` vs `∅`
* language vs grammar
* terminal vs non-terminal
* generation vs recognition
---
# The chain

```text
symbol
  ↓
alphabet
  ↓
string
  ↓
language
  ↓
grammar
```

---
# The chain
## contd.

And next:

```text
language
  ↓
recognizer
```
---
# Exit question

Explain the difference between:

1. an **alphabet**
2. a **string**
3. a **language**
4. a **grammar**

Give one example of each.
---
# Q&A
===
title: Deterministic and Nondeterministic Finite Automata
author: Josef Pospíšil
date: 2026-10-05
---
# Theoretical Informatics

## Deterministic and Nondeterministic Finite Automata

**EIEC4E / INFOAN1**

How can a machine recognize a language?
---
# I work with a living language

## Janet

I actively build software in Janet.

* member of the Janet GitHub organization
* contributor to the Janet ecosystem
* my own runtime and research work uses Janet

So formal languages are not museum pieces.

> They are part of how real programming languages live.
---
# Greek symbols 🏛️

Some letters we will meet:

```text
Σ σ   sigma     SIG-muh
ε     epsilon   EP-sih-lon
δ     delta     DEL-tuh
λ     lambda    LAM-duh
Γ γ   gamma     GAM-uh
Ω ω   omega     oh-MAY-guh
```

We will pronounce them in English.
---
# Math symbols 🏛️

```text
x ∈ A       x belongs to A
x ∉ A       x does not belong to A
A ⊆ B       A is a subset of B
A × B       A cross B
A → B       A maps / goes to B
a ⇒ b       a derives b
|w|         length of w
{ ... }     a set
|           such that
```
---
# Last time

```text
Σ = {0, 1}
```

What is this?
---
# An alphabet

```text
Σ = {0, 1}
```

`Σ` is an **alphabet**.

A finite set of available symbols.
---
# And this?

```text
101
```
---
# A string

```text
101
```

is a **string** over:

```text
Σ = {0, 1}
```

A finite sequence of symbols.
---
# And this?

```text
L = { w ∈ {0,1}* | w ends in 01 }
```

Can you read it in English?
---
# A language

```text
L = { w ∈ {0,1}* | w ends in 01 }
```

> `L` is the set of all binary strings ending in `01`.

Formally:

```text
L ⊆ Σ*
```
---
# Last time

We moved through:

```text
symbol
   ↓
alphabet
   ↓
string
   ↓
language
```
---
# Grammar

A grammar answers:

> How can valid strings be generated?

We wrote:

```text
G = (N, Σ, P, S)
```

and generated strings by applying production rules.
---
# Another question

Suppose I give you:

```text
1101
```

Can a machine decide whether:

```text
1101 ∈ L
```
---
# Generation vs recognition

Grammar:

> How can valid strings be generated?

Recognizer:

> Given a string, does it belong to the language?
---
# Our language again

```text
L = { w ∈ {0,1}* | w ends in 01 }
```

We want a machine that answers:

```text
1101  → yes
1010  → no
```
---
# Input arrives over time

Imagine the machine receives:

```text
1 1 0 1
```

one symbol at a time.

After every symbol it must decide:

> What information should I remember?
---
# Do we need everything?

After reading:

```text
1011010010
```

does the machine need to remember the whole string

just to decide whether it eventually ends in:

```text
01
```
---
# Probably not

Most of the past no longer matters.

We only need to preserve information that may affect the future decision.

> A machine can forget irrelevant history.
---
# State

A **state** represents information the machine currently remembers.

Not necessarily everything that happened.

Only what still matters.
---
# State as compressed history

Think of a state as:

> a summary of the past sufficient for deciding what to do next

For our language:

```text
ends in 01
```

what summaries might be useful?
---
# What situations matter?

Before drawing any circles:

> What different situations does the machine need to distinguish?
---
# Three situations

### q₀ Nothing useful currently ends the string.

### q₁ The current string ends in:

```text
0
```

### q₂ The current string ends in:

```text
01
```
---
# Why these states?

We do **not** remember the whole input.

We remember only:

```text
nothing useful
```

```text
ends in 0
```

```text
ends in 01
```

That is enough.
---
# Start at q₀

Before reading anything:

```text
ε
```

we have not seen:

```text
0
```

```text
01
```

So the machine begins in:

```text
q₀
```
---
# From q₀

We currently have:

> nothing useful

What should happen if the next symbol is:

```text
0
```

And what if it is:

```text
1
```
---
# From q₀

Read `0`:

```text
q₀ --0--> q₁
```

because we now end in `0`.

Read `1`:

```text
q₀ --1--> q₀
```

Nothing useful for `01` has appeared.
---
# From q₁

We currently end in:

```text
0
```

What happens after another:

```text
0
```

What happens after:

```text
1
```
---
# From q₁

Read `0`:

```text
q₁ --0--> q₁
```

The new `0` may itself begin a future `01`.

Read `1`:

```text
q₁ --1--> q₂
```

Now we end in `01`.
---
# From q₂

We currently end in:

```text
01
```

What happens if another symbol arrives?

```text
0
```

or:

```text
1
```
---
# From q₂

Read `0`:

```text
q₂ --0--> q₁
```

We now end in `0`.

Read `1`:

```text
q₂ --1--> q₀
```

We no longer end in `0` or `01`.
---
# Our transitions

```text
q₀ --0--> q₁
q₀ --1--> q₀

q₁ --0--> q₁
q₁ --1--> q₂

q₂ --0--> q₁
q₂ --1--> q₀
```

The machine is now completely described.
---
# Accepting state

Which state means:

> If the input ended now, the string would belong to `L`.
---
# q₂ is accepting

```text
q₂
```

means:

> the input currently ends in `01`

So:

```text
F = {q₂}
```
---
# Accepting does not mean stop

Suppose we enter:

```text
q₂
```

but another input symbol arrives.

The machine continues.

> Acceptance is decided only after the whole input is consumed.
---
# When does the machine accept?

A string is accepted if:

1. we start in the initial state
2. read the whole string
3. follow one transition for each symbol
4. finish in an accepting state
---
# Deterministic

Why is this machine **deterministic**?

For every:

```text
current state
```

and every:

```text
input symbol
```

there is **exactly one** next state.
---
# Deterministic Finite Automaton

A **DFA** is formally:

```text
M = (Q, Σ, δ, q₀, F)
```

Five components describe the whole machine.
---
# Q and Σ

```text
Q
```

is the finite set of states.

For our machine:

```text
Q = {q₀, q₁, q₂}
```

And:

```text
Σ = {0, 1}
```

is the input alphabet.
---
# q₀ and F

```text
q₀ ∈ Q
```

is the initial state.

And:

```text
F ⊆ Q
```

is the set of accepting states.

For our machine:

```text
F = {q₂}
```
---
# The transition function

```text
δ
```

describes how the state changes.

Formally:

```text
δ : Q × Σ → Q
```
---
# Read it in English

```text
δ : Q × Σ → Q
```

means:

> Give `δ` a current state and one input symbol.

> It gives you the next state.
---
# For example

```text
δ(q₁, 1) = q₂
```

Read:

> If the machine is in `q₁` and reads `1`, the next state is `q₂`.
---
# Transition table

The same machine:

```text
        0     1
      -----------
→ q₀ | q₁    q₀
  q₁ | q₁    q₂
* q₂ | q₁    q₀
```

`→` initial state

`*` accepting state
---
# Same machine

We can represent one automaton as:

* a state diagram
* a transition table
* a transition function

Different representations.

Same mathematical object.
---
# The machine recognizes a language

We write:

```text
L(M)
```

for the language accepted by machine `M`.

Formally:

```text
L(M) = { w ∈ Σ* | M accepts w }
```
---
# We closed the loop

Lecture 1:

```text
language
```

Today:

```text
language
   ↓
machine
```

And the machine itself defines:

```text
L(M)
```
---
# One rule made it deterministic

For each:

```text
(state, symbol)
```

there was exactly:

```text
one next state
```

But must a machine always work this way?
---
# What if there are choices?

Imagine that after reading one symbol the machine could say:

> Maybe go here.

> Or maybe go there.

Now there may be several possible computations.
---
# Nondeterministic Finite Automaton

An **NFA** may have:

* no possible next state
* one possible next state
* several possible next states

for the same state and input symbol.
---
# Which path does it choose?

That is almost the wrong question.

Conceptually, consider **all possible paths**.

The NFA accepts if:

> at least one possible path accepts.
---
# DFA vs NFA

DFA:

```text
one current state
```

NFA:

```text
a set of possible current states
```
---
# Formal difference

For a DFA:

```text
δ : Q × Σ → Q
```

For an NFA:

```text
δ : Q × Σ → 𝒫(Q)
```

where:

```text
𝒫(Q)
```

means a set of possible states.
---
# More powerful?

An NFA certainly *looks* more powerful.

It can explore several possibilities at once.

So does it recognize more languages?
---
# Surprisingly...

No.

> DFA and NFA recognize exactly the same class of languages.

They differ in how they describe the computation,

not in what languages they can recognize.
---
# Now become the machine

## Workshop

Enough new machinery.

Let us run it.
---
# Our first machine

Language:

```text
L = { w ∈ {0,1}* | w ends in 01 }
```

Three positions in the room:

```text
q₀   nothing useful

q₁   ends in 0

q₂   ends in 01
```

`q₂` is accepting.
---
# I am the current state

I start at:

```text
q₀
```

You send me symbols:

```text
0
```

or:

```text
1
```

After every symbol, tell me where I must move.
---
# Run this

```text
01
```
---
# Run this

```text
010
```
---
# Run this

```text
1101
```
---
# Run this

```text
01010
```
---
# And this?

```text
ε
```

Do I move?

Do we accept?
---
# Medal challenge 🏅

Now one of you becomes the automaton.

Start at:

```text
q₀
```

Process:

```text
1100101
```

The class sends the symbols.

You move.
---
# Medal challenge 🏅
## contd.

At the end:

> Are you accepting?

And more importantly:

> Why are you standing in this state?
---
# A different language

Now let:

```text
L = {
  w ∈ {0,1}*
  |
  w contains an even number of 1s
}
```

We need another DFA.
---
# Do not draw yet

First ask:

> What information about the past must the machine remember?

Do we need the whole input?
---
# What actually matters?

Consider:

```text
0
10
101
1011
10110
```

What property must we keep track of?
---
# Only parity

We only need to distinguish:

```text
even number of 1s so far
```

from:

```text
odd number of 1s so far
```

Two memories.

Two states.
---
# Your task

Build the automaton.

Decide:

1. What are the states?
2. Which state is initial?
3. Which state is accepting?
4. What does `0` do?
5. What does `1` do?
---
# Start state

Before reading anything:

```text
ε
```

we have seen:

```text
0 ones
```

Is zero even or odd?
---
# Therefore

We begin in:

```text
EVEN
```

And `EVEN` is also the accepting state.
---
# What does 0 do?

If we have seen an even number of `1`s,

and then read:

```text
0
```

does the number of `1`s change?
---
# 0 preserves the state

```text
EVEN --0--> EVEN

ODD  --0--> ODD
```

Reading `0` does not change parity.
---
# What does 1 do?

If we read another:

```text
1
```

what happens to parity?
---
# 1 toggles the state

```text
EVEN --1--> ODD

ODD  --1--> EVEN
```

Every `1` switches parity.
---
# The whole machine

```text
            0      1
         ------------
→ * EVEN | EVEN   ODD
    ODD  | ODD    EVEN
```

Only two states are necessary.
---
# Test it

What happens with:

```text
ε
```

```text
11
```

```text
1010
```

```text
111
```
---
# Compare our two machines

For:

```text
ends in 01
```

the state remembers:

> relevant recent history
---
# Compare our two machines
## contd.

For:

```text
even number of 1s
```

the state remembers:

> an accumulated property of the history
---
# What is a state?

Not:

> a circle with a name

But:

> the information about the past that still matters for the future
---
# Keep these ideas

* language → set of strings
* recognizer → decides membership
* state → relevant memory
* transition → update of that memory
* DFA → exactly one next state
* NFA → several possible next states
* acceptance → after the complete input
---
# The larger picture

```text
formal language
      ↓
  recognizer
      ↓
finite automaton
```

Next we will discover another way to describe the same family of languages.
---
# Next: Regular Languages

Machines are one description.

Expressions are another.

Soon we will connect:

```text
finite automata
      ↕
regular languages
      ↕
regular expressions
```
---
# Exit question

In your own words:

> What does a state remember?

And:

> When exactly does a DFA accept a string?
---
# Q&A
===
title: Mealy and Moore Machines
author: Josef Pospíšil
date: 2026-10-13
---

# Theoretical Informatics
## Mealy and Moore Machines

EIEC4E / INFOAN1

From recognizing strings to producing output.

---

# First, a question

What does a state represent?

And why does a machine need one?

---

# A state remembers

**The information about the past that matters for the future.**

Not necessarily the whole past.

Only what is needed to decide what happens next.

---

# Last time

## DFA

Exactly one next state for every state and input symbol.

## NFA

Possibly several next states.

Both recognize languages.

---

# Our old friend

Σ = {0, 1}

L = {w ∈ Σ* | w ends in 01}

Remember the three states?

---

# Our old friend
## contd.

- q₀ — no useful suffix
- q₁ — ends in `0`
- q₂ — ends in `01`

What was the purpose of q₂?

---

# The DFA we built

```
State | Input 0 | Input 1
------+---------+--------
q₀    | q₁      | q₀
q₁    | q₁      | q₂
q₂    | q₁      | q₀
```

Initial state: q₀

Accepting state: q₂

---

# A little puzzle

Our DFA reads:

`011`

Did it encounter `01`?

Does it accept the string?

Are those the same question?

---

# Not quite

`011`

```
q₀ --0--> q₁ --1--> q₂ --1--> q₀
```

It encountered `01`.

But the final state is q₀.

**The DFA rejects.**

---

# A different problem

What if we want the machine to signal whenever it encounters `01`?

Not just at the end.

While it is reading the input!

---

# Input and output

For example:

```
Input:   0 1 1
Output:  0 1 0
```

Every `1` in the output means:

**We have just detected `01`.**

Can a finite-state machine do that?

---

# A transducer

A machine that produces output while processing input.

```
       input
         |
         v
   +-------------+
   |   Machine   |
   +-------------+
         |
         v
       output
```

A **finite-state transducer**.

---

# Where might we use one?

- A door controller reacting to credentials
- A vending machine responding to coins
- A network protocol producing replies

Not just accepting or rejecting.

**Producing behaviour.**

---

# Let's build one

We want to detect every occurrence of:

`01`

What information about the past must we remember?

Think before drawing.

---

# Two states might be enough

- q₀ — the last symbol was not `0`, or there was no input yet
- q₁ — the last symbol was `0`

Why don't we need a third state?

---

# Meet the Mealy machine

A transition determines two things:

1. The next state
2. The output

```
current state + input
          |
          v
   next state + output
```

**Output belongs to the transition.**

---

# A new arrow notation

```
q₀ --0/0--> q₁
```

Read it as:

- We are in q₀
- We read `0`
- We produce `0`
- We move to q₁

---

# A new arrow notation
## contd.

The label on the arrow is:

**input / output**

```
q₀ --0/0--> q₁
      ^
      |
  input/output
```

The first symbol is consumed.

The second is produced.

---

# Your turn

We are in q₁.

The next input is `1`.

What happens?

```
q₁ --1/?--> ?
```

Remember what q₁ means.

---

# The important transition

```
q₁ --1/1--> q₀
```

We have detected `01`!

Emit `1`.

The new input ends in `1`, so return to q₀.

---

# Our first Mealy machine

```
State | Input 0  | Input 1
------+----------+----------
q₀    | q₁ / 0   | q₀ / 0
q₁    | q₁ / 0   | q₀ / 1
```

Each entry means:

**next state / output**

Initial state: q₀

---

# The complete machine

```
q₀ --0/0--> q₁
q₀ --1/0--> q₀

q₁ --0/0--> q₁
q₁ --1/1--> q₀
```

Notice:

There are no accepting states here.

We are producing output, not deciding membership.

---

# Run the machine

Input:

`001011`

What output does our Mealy machine produce?

And where does it finish?

---

# Run the machine
## contd.

```
Input:   0 0 1 0 1 1
Output:  0 0 1 0 1 0
```

Final state: q₀

We detected `01` twice.

The output is `001010`.

---

# Why only two states?

We do not need a separate state meaning:

"I just detected 01."

The output `1` already reports that event.

We only need to remember:

**Was the previous symbol `0`?**

---

# Another approach

What if output didn't belong to transitions?

What if each state had its own output?

Remember our original three-state DFA?

---

# Meet the Moore machine

Every state has an output.

```
q₀ / 0
q₁ / 0
q₂ / 1
```

And the output depends on the current state.

**Output belongs to the state.**

---

# Our Moore machine

```
State | Output | Input 0 | Input 1
------+--------+---------+--------
q₀    |   0    | q₁      | q₀
q₁    |   0    | q₁      | q₂
q₂    |   1    | q₁      | q₀
```

Initial state: q₀

Do you recognize the transitions?

---

# A familiar machine!

This is our old DFA for strings ending in `01`.

But now:

- q₂ is not an accepting state
- q₂ has output `1`
- Every state has an output

**Same state transitions. Different purpose.**

---

# Run the Moore machine

Again:

`001011`

Which states will we visit?

When will the machine produce `1`?

---

# Run the Moore machine
## contd.

```
Input:      0    0    1    0    1    1

States:
q₀ --> q₁ --> q₁ --> q₂ --> q₁ --> q₂ --> q₀

Output:     0    0    1    0    1    0
```

After each symbol, we observe the output of the new state.

---

# A small timing detail

A Mealy machine produces output **on each transition**.

A Moore machine has an output **in every state**.

That includes its initial state, before any input!

---

# A small timing detail
## contd.

For our example:

```
Mealy:   0 0 1 0 1 0

Moore: 0 0 0 1 0 1 0
       ^
       |
  initial output
```

When comparing machines, we must agree **when** outputs are observed.

---

# Mealy vs Moore

```
Property    | Mealy        | Moore
------------+--------------+-----------
Output on   | Transitions  | States
Depends on  | State+input  | State
Our example | 2 states     | 3 states
```

Both are finite-state transducers.

---

# Mealy vs Moore
## contd.

**Mealy**

Output is determined when a transition happens.

**Moore**

Output is determined by the state we are in.

They can express equivalent input/output behaviour, with suitable handling of timing.

---

# Why different numbers of states?

In our Mealy machine:

**Detecting `01` is an event on an arrow.**

In our Moore machine:

**Having just detected `01` is a state.**

Different representations of the same useful behaviour.

---

# Now the mathematics 🏛️

Both machines can be described as:

M = (Q, Σ, Γ, δ, ω, q₀)

Where:

- Q — finite set of states
- Σ — input alphabet
- Γ — output alphabet

---

# Now the mathematics 🏛️
## contd.

The remaining components:

- δ — transition function
- ω — output function
- q₀ — initial state

We already know δ and q₀ from DFA.

Only the output function is new.

---

# Mealy: two functions 🏛️

Transition function:

δ: Q × Σ → Q

Output function:

ω: Q × Σ → Γ

Both receive:

**current state + input symbol**

---

# Mealy: two functions 🏛️
## contd.

The transition function answers:

**Where do we go?**

The output function answers:

**What do we produce?**

For example:

δ(q₁, 1) = q₀

ω(q₁, 1) = 1

---

# Moore: one difference 🏛️

Transition function:

δ: Q × Σ → Q

Output function:

ω: Q → Γ

The output function only needs the state.

That is the whole conceptual difference!

---

# Moore: one difference 🏛️
## contd.

For our `01` detector:

ω(q₀) = 0

ω(q₁) = 0

ω(q₂) = 1

Every state has exactly one output.

---

# One more distinction

Our old DFA had:

F ⊆ Q

The set of accepting states.

Our transducer definitions do not need F.

Their purpose is different:

**Recognizers decide membership.**

**Transducers produce output.**

---

# Now become the machine 🎬
## Workshop

We will use the same `01` detector.

First as a Mealy machine.

Then as a Moore machine.

Let's see whether we can feel the difference.

---

# Human Mealy machine 🎬

Two positions in the room:

```
q₀ — previous symbol is not 0

q₁ — previous symbol is 0
```

One person is the **current state**.

Another person announces the **output**.

---

# Human Mealy machine 🎬
## contd.

The class provides the input.

At each symbol:

1. Determine the transition
2. Announce the output
3. Move to the next state

Remember:

**The output is on the arrow.**

---

# Feed the machine

Try:

`01`

`011`

`00101`

`111`

After every symbol:

- Where are we now?
- What did we output?

---

# We need volunteers 🏅

Two students.

One moves.

One announces the output.

You can consult the transition table.

**A good explanation matters more than speed.**

Medal opportunity!

---

# Human Moore machine 🎬

Now we need three positions:

```
q₀ : output 0

q₁ : output 0

q₂ : output 1
```

Each position has its own output.

---

# Human Moore machine 🎬
## contd.

The announcer no longer reads the arrow's output.

Instead, the announcer reads the output of the **current state**.

Even the initial state has an output.

---

# Try the same input

`001011`

First run it as Mealy.

Then as Moore.

Compare the outputs after each input symbol.

What changed?

What stayed the same?

---

# A little challenge

The machine processes:

`101001`

Predict the output.

First without moving.

Then let our human machine verify it.

---

# A little challenge
## Answer

```
Input:   1 0 1 0 0 1
Output:  0 0 1 0 0 1
```

One occurrence of `01` after the third symbol.

Another after the sixth.

The machine does not need to store the full input.

---

# Find the bug

Someone wrote:

```
q₀ --0/0--> q₁
q₀ --1/0--> q₀

q₁ --0/1--> q₁
q₁ --1/1--> q₀
```

Only one transition is wrong.

Find a short input that exposes the error.

---

# Find the bug
## Answer

The wrong transition:

```
q₁ --0/1--> q₁
```

Try input:

`00`

The broken machine reports a detection!

But `00` does not contain `01`.

---

# Find the bug
## contd.

Correct transition:

```
q₁ --0/0--> q₁
```

We stay in q₁ because the last symbol is still `0`.

But no `01` has been detected.

---

# Design your own machine

## A turnstile

Two possible states:

- LOCKED
- UNLOCKED

Two input symbols:

- `coin`
- `push`

Can we design a Mealy machine?

---

# What should it do?

When LOCKED:

- `coin` → unlock
- `push` → deny

When UNLOCKED:

- `coin` → refund
- `push` → allow passage and lock again

---

# What should it do?
## contd.

First decide the transitions.

Then add the outputs.

Questions:

- What information must the machine remember?
- What should happen for every state/input pair?

---

# A possible solution

```
State    | coin                | push
---------+---------------------+----------------
LOCKED   | UNLOCKED / unlock   | LOCKED / deny
UNLOCKED | UNLOCKED / refund   | LOCKED / pass
```

Initial state: LOCKED

Is every transition specified?

Is the machine deterministic?

---

# Test your design

Input:

```
coin push push coin coin push
```

Expected output:

```
unlock pass deny unlock refund pass
```

Can somebody trace the whole run?

---

# One last design question

Would a Moore machine be more natural for our turnstile?

Consider:

- Reporting a condition, such as LOCKED
- Reporting an event, such as PASS

What does each model make easier to express?

---

# What did we learn?

A state is information about the past that matters.

A transition updates that information.

A Mealy machine produces output on transitions.

A Moore machine associates output with states.

---

# What did we learn?
## contd.

Both models can describe useful computational behaviour.

And both rely on the same fundamental idea:

**The current state contains the relevant memory of the past.**

---

# The bigger picture

```
Language
   ↓
Recognizer
   ↓
Finite automaton
   ↓
Transducer
   ↓
Reactive behaviour
```

Finite-state machines are not just diagrams.

They are models of computation.

---

# Before you go

Two questions:

1. Where is the output defined in a Mealy machine?
2. Where is the output defined in a Moore machine?

And one bigger question:

**What kinds of information can't a finite-state machine remember?**

---

# Q&A
===
title: Introduction to Prolog
author: Josef Pospíšil
date: 2026-10-20
---
# Introduction to Prolog

EIEC4E / INFOAN1 · Theoretical Informatics

Lecture 4 · From transitions to relations

---
# One question from last time 💬

**What kinds of information can't a finite-state machine remember?**

Think of something whose required memory keeps growing.

---
# A fixed amount of memory

A finite-state machine has finitely many states.

Its current state summarises the input seen so far.

It cannot distinguish arbitrarily many different histories.

---
# What can it remember?

- The last two symbols.
- Whether the number of `1`s is even or odd.
- The exact number of `1`s up to a fixed limit.

---
# What can't it remember?

- An exact count with no upper bound.
- Arbitrarily deep parenthesis nesting.
- An arbitrarily long word for exact comparison later.

---
# The important qualification

**Any fixed amount can fit in enough states.**

The limitation appears when the required memory can grow without bound.

More states move a fixed limit. They do not remove it.

---
# A quick sweep: DFA and NFA

States record distinctions relevant to recognition.

Transitions describe how input changes the state.

Acceptance depends on the state after the whole word.

---
# A quick sweep: Mealy and Moore

Both describe machines that produce outputs.

Mealy associates outputs with state/input pairs.

Moore associates outputs with states.

---
# A different description of computation

With automata, we specified states and transitions.

With Prolog, we will describe relations and rules.

Then we will ask which answers follow.

---
# Today's destination

- Read facts and ask queries.
- Write a rule and explain its answers.
- Follow unification and backtracking.

---
# One small world

Our world contains four places: `a`, `b`, `c`, `d`.

There are directed edges from `a` to `b`, from `b` to `c`, and from `a` to `d`.

We will describe this world in Prolog.

---
# Facts

```prolog
edge(a, b).
edge(b, c).
edge(a, d).
```

Each line states one directed edge.

---
# Reading a fact

```prolog
edge(a, b).
```

“There is an edge from `a` to `b`.”

Argument order carries meaning.

---
# Predicates and arity 🏛️

`edge/2` names a predicate with two arguments.

`/2` describes the arity. It is not division here.

`edge/1` and `edge/2` would be different predicates.

---
# Atoms 🏛️

Atoms name things: `a`, `prague`, `station`.

Simple unquoted atoms begin with a lowercase letter.

Single quotes allow names such as `'New Town'`.

---
# Variables 🏛️

Variables begin with an uppercase letter or underscore.

Examples: `X`, `Place`, `Destination`.

A variable can stand for a term we have not yet determined.

---
# Terms 🏛️

- Atoms and numbers are terms: `a`, `42`.
- Variables are terms: `X`.
- Compound terms have structure: `edge(a, X)`.

---
# Small syntax, large consequences

```prolog
edge(a, b).  % A fact ends with a full stop.
```

`a` is an atom. `A` is a variable.

Prolog distinguishes uppercase and lowercase letters.

---
# Loading our world 🎬

Save the three facts in `world.pl`.

Start SWI-Prolog with `swipl`, then enter:

```prolog
?- [world].
```

---
# Source and query

Put facts and rules in the `.pl` file.

Type queries at the `?-` prompt.

In these slides, `?-` marks a query, not a source clause.

---
# A question with no variables 💬

```prolog
?- edge(a, b).
```

Can this goal be proved using our facts?

---
# A question with no variables
## contd.

```prolog
?- edge(a, b).
true.
```

The fact matches the goal.

---
# A question with no matching fact 💬

```prolog
?- edge(b, a).
```

Does reversing the arguments preserve the answer?

---
# A question with no matching fact
## contd.

```prolog
?- edge(b, a).
false.
```

We stated no edge from `b` to `a` and supplied no rule deriving one.

---
# What does failure tell us?

For this terminating query, Prolog found no proof in the program.

That describes our program's knowledge.

It does not establish a fact about every possible real world.

---
# A question with a variable 💬

```prolog
?- edge(a, X).
```

Which places can we reach directly from `a`?

---
# A question with a variable
## contd.

```prolog
X = b ;
X = d.
```

Two different bindings satisfy the query.

---
# Asking for another answer 🎬

At the answer prompt, `;` requests another solution.

Enter accepts the current answer and stops the search.

Exact punctuation at the end can depend on remaining choices.

---
# The scope of a variable

Within one query, repeated `X` means the same variable.

In a new query, `X` is a fresh variable.

Variables in separate clauses are also independent.

---
# An answer we do not need

```prolog
?- edge(a, _).
```

“Does `a` have an outgoing edge?”

Each plain `_` is a fresh anonymous variable.

---
# A first prediction 🧪

```prolog
?- edge(X, c).
?- edge(c, X).
```

Predict all answers to each query separately.

---
# A first prediction
## contd.

`edge(X, c)` has the answer `X = b`.

`edge(c, X)` has no solution.

Incoming and outgoing edges are different relations to a place.

---
# Unification

Unification makes two terms the same by binding variables.

```prolog
?- edge(a, X) = edge(a, b).
```

The binding is `X = b`.

---
# Unification
## contd.

Compound terms must agree in functor and arity.

Their corresponding arguments must also unify.

`edge(a, X)` cannot unify with `edge(b, c)`.

---
# The same variable twice 💬

```prolog
?- edge(X, X) = edge(a, b).
```

Can one binding for `X` satisfy both positions?

---
# The same variable twice
## contd.

The answer is `false`.

The first position requires `X = a`.

The second requires `X = b`, but `a` and `b` differ.

---
# Bindings constrain later goals

```prolog
?- X = a, X = b.
```

This query fails.

The second goal cannot overwrite the binding from the first.

---
# The meaning of `=`

```prolog
?- X = 1 + 2.
```

`X` becomes the compound term `1 + 2`.

`=` performs unification. Arithmetic evaluation is a separate topic.

---
# Combining questions

```prolog
?- edge(a, Y), edge(Y, c).
```

A comma joins goals with **and**.

The same `Y` must connect both edges.

---
# Combining questions
## contd.

The first goal can bind `Y = b`.

Then the second goal becomes `edge(b, c)`.

Both goals succeed, so `Y = b` is an answer.

---
# A relation we have not listed

There is a route of exactly two edges from `a` to `c`.

We have facts for the individual edges.

Can we describe two-edge routes with one general rule?

---
# A rule

```prolog
two_steps(X, Z) :-
    edge(X, Y), edge(Y, Z).
```

“Two steps connect `X` to `Z` if an intermediate `Y` connects the edges.”

---
# Head and body 🏛️

The **head** is `two_steps(X, Z)`.

The **body** is `edge(X, Y), edge(Y, Z)`.

`:-` reads as “if”. The body supplies sufficient conditions for the head.

---
# The intermediate place

`X` and `Z` are the endpoints of the relation.

`Y` occurs only in the body of this rule.

A successful proof needs some `Y` satisfying both goals.

---
# Rules can answer different questions

```prolog
?- two_steps(a, c).
?- two_steps(a, Destination).
?- two_steps(Start, c).
```

The same rule supports checking and finding bindings.

---
# Following one query 🔎

```prolog
?- two_steps(a, Destination).
```

We will follow how Prolog searches for an answer.

---
# Following one query
## contd.

The query unifies with the rule head.

The body supplies the new goals:

```prolog
edge(a, Y), edge(Y, Destination).
```

---
# Following one query
## contd.

The first matching edge fact is `edge(a, b)`.

This binds `Y = b`, leaving:

```prolog
edge(b, Destination).
```

---
# Following one query
## contd.

`edge(b, c)` matches the remaining goal.

The answer is `Destination = c`.

Every goal in this branch has succeeded.

---
# Is there another answer? 💬

The first goal could also use `edge(a, d)`.

That would bind `Y = d`.

What must succeed next?

---
# Is there another answer?
## contd.

The remaining goal is `edge(d, Destination)`.

Our original program has no matching fact.

This branch fails. There is no second answer.

---
# Backtracking

Prolog returns to a choice with an untried alternative.

It undoes bindings made since that choice.

Then it tries another way to satisfy the goals.

---
# Search order

For our ordinary Prolog clauses, goals run left to right.

Matching clauses are tried in their program order.

Search follows a branch before returning to alternatives.

---
# Meaning and execution

A rule expresses a logical relationship.

Its written order also guides Prolog's search.

Later, recursion will make termination an important question.

---
# A rule-writing exercise 🧪

Define `incoming(To, From)` using `edge/2`.

It should hold when an edge goes from `From` to `To`.

Predict the answers to `incoming(c, Who)`.

---
# A rule-writing exercise
## contd.

```prolog
incoming(To, From) :- edge(From, To).
```

`incoming(c, Who)` has the answer `Who = b`.

This changes the argument convention, not the direction of any edge.

---
# All pairs 🧪

```prolog
?- two_steps(Start, End).
```

Find every pair using the original three edge facts.

---
# All pairs
## contd.

The only answer is `Start = a, End = c`.

The witness is the intermediate place `b`.

The other edges cannot start a complete two-edge route.

---
# Changing the world 🧪

Append `edge(d, e).` to `world.pl`.

Predict all answers to `two_steps(a, X)` now.

Which previously failing branch will succeed?

---
# Changing the world
## contd.

The answers are `X = c`, then `X = e`.

The intermediate places are `b` and `d`.

After saving the file, run `make.` at the prompt to reload changes.

---
# Finding the mistake 🧪

```prolog
two_steps(X, Z) :-
    edge(X, Y), edge(W, Z).
```

Does this require the two edges to meet?

---
# Finding the mistake
## contd.

`Y` and `W` are different variables.

The two edges can be unrelated.

Use the same intermediate variable in both goals.

---
# Answers and proofs

Different paths can produce the same endpoint binding.

Ordinary Prolog search may return that binding more than once.

Enumerating proofs does not automatically remove duplicates.

---
# What have we gained?

We can state a relation once and ask several kinds of questions.

Variables carry information through a proof.

Prolog's runtime manages terms, bindings and search beyond an FSM's fixed state.

---
# Before you leave 🧪

- How do `a` and `A` differ?
- What does the comma in a rule body mean?
- What happens when Prolog backtracks?

---
# Before you leave
## contd.

- `a` is an atom. `A` is a variable.
- The comma means both goals must succeed.
- Backtracking undoes bindings and tries alternatives.

---
# What comes next?

Rules can also refer to the relation they define.

That will let us describe routes of arbitrary finite length.

We will need a stopping case and a careful search order.

---
# References

[SWI-Prolog: Getting started](https://www.swi-prolog.org/pldoc/man?section=quickstart)

[SWI-Prolog: Syntax](https://www.swi-prolog.org/pldoc/man?section=syntax)

[SWI-Prolog: Unification](https://www.swi-prolog.org/pldoc/man?section=compare)

---
# Questions 💬

Which part of an answer comes from the facts?

Which part comes from a rule?

Which part depends on the search?
===
title: Prolog — Logic, Recursion and Search
author: Josef Pospíšil
date: 2026-10-27
---
# Prolog: Logic, Recursion and Search

EIEC4E / INFOAN1 · Theoretical Informatics

Lecture 5 · What a program means and how it runs

---
# Why are we studying Prolog? 💬

We have studied sets, relations and machines.

Prolog gives us an executable way to describe relations and ask questions.

What does the computer actually do to answer them?

---
# A small laboratory for computation

A few facts describe a world.

A rule expresses a relationship we want to investigate.

A query lets us watch an interpreter search for an answer.

---
# The mathematical connection

A binary relation is a set of ordered pairs.

`edge(a, b).` states that the pair `(a, b)` belongs to an edge relation.

Rules let us describe further relations using the ones we already have.

---
# A computation as a proof search

To establish a goal, Prolog looks for a matching fact or rule.

A rule replaces that goal with the conditions in its body.

An answer records bindings from a successful derivation.

---
# Meaning and execution

**Meaning:** which pairs belong to a relation?

**Execution:** which goals does Prolog try, and in what order?

We need both questions to explain a program's behaviour.

---
# Today's destination

- Explain a recursive relation.
- Predict the order in which answers appear.
- Explain how a search can miss an existing answer by looping.

---
# A brief recall 🏛️

A fact states a relation instance.

A rule gives sufficient conditions for its head.

A query asks for a proof and, where relevant, variable bindings.

---
# One shared variable

```prolog
two_steps(X, Z) :-
    edge(X, Y), edge(Y, Z).
```

The same `Y` makes the two edges meet.

---
# Our graph for today

```prolog
edge(a, b).
edge(b, c).
edge(a, d).
edge(d, e).
```

Keep this fact order when predicting answer order.

---
# A quick prediction 🧪

```prolog
?- two_steps(a, X).
```

Which bindings satisfy the query, and in what order?

---
# A quick prediction
## contd.

The answers are `X = c`, then `X = e`.

The intermediate places are `b` and `d`.

After these alternatives, the search finishes.

---
# The limit of a fixed-length rule

`two_steps/2` describes exactly two edges.

We could write a separate rule for three edges, then four.

Can one definition describe every positive route length?

---
# A recursive idea

There is a route from `X` to `Y` if there is a direct edge.

There is also a route if an edge reaches some `Z` from which `Y` is reachable.

The second case uses the relation we are defining.

---
# The base case 🏛️

```prolog
reachable(X, Y) :- edge(X, Y).
```

One edge already establishes reachability.

This clause can succeed without another reachability call.

---
# The recursive case 🏛️

```prolog
reachable(X, Y) :-
    edge(X, Z), reachable(Z, Y).
```

Take one edge, then establish a route from the new place.

---
# The complete definition

```prolog
reachable(X, Y) :- edge(X, Y).
reachable(X, Y) :-
    edge(X, Z), reachable(Z, Y).
```

These are alternative clauses for the same predicate.

---
# Why this describes routes

The base clause establishes a route of length one.

The recursive clause adds an edge before an existing route.

Every finite, non-empty route can be decomposed in this way.

---
# Our definition of reachability

**At least one edge must be traversed.**

Revisiting a place is allowed by these rules.

In graph terminology, the witness may therefore be a directed walk.

---
# Relation notation 🏛️

If `R` is the edge relation, positive-length reachability is its transitive closure, `R⁺`.

The reflexive transitive closure, `R*`, also includes zero-length routes.

Our current program describes `R⁺`.

---
# Is every place reachable from itself? 💬

```prolog
?- reachable(a, a).
```

Use the original acyclic graph and our positive-length convention.

---
# Is every place reachable from itself?
## contd.

The answer is `false` in the original graph.

No non-empty route returns from `a` to `a`.

With a directed cycle, self-reachability can become true.

---
# One relation, several questions

```prolog
?- reachable(a, e).
?- reachable(a, Destination).
?- reachable(Start, e).
```

We can check a pair or search for endpoints.

---
# Following a proof 🔎

```prolog
?- reachable(a, e).
```

The route exists. How will Prolog find it?

---
# Following a proof
## contd.

The first clause asks for `edge(a, e)`.

There is no matching fact.

Prolog then tries the recursive clause.

---
# Following a proof
## contd.

The recursive clause supplies these goals:

```prolog
edge(a, Z), reachable(Z, e).
```

The first matching edge binds `Z = b`.

---
# Following a proof
## contd.

Now the remaining goal is `reachable(b, e)`.

There is no direct edge from `b` to `e`.

The recursive case follows the edge from `b` to `c`.

---
# A dead end

The remaining goal becomes `reachable(c, e)`.

`c` has no outgoing edges in our original graph.

Both clauses fail for this goal.

---
# Backtracking to a choice

The choices through `b` are exhausted.

Prolog returns to `edge(a, Z)` and tries `Z = d`.

Bindings from the abandoned branch no longer constrain this alternative.

---
# A successful alternative

The new remaining goal is `reachable(d, e)`.

Its base case matches the fact `edge(d, e)`.

The original query succeeds through the route `a`, `d`, `e`.

---
# What the proof establishes

We have found one witness for reachability.

A successful answer need not describe every possible route.

Requesting another answer continues the search for another proof.

---
# Variables belong to their invocation

Each new use of a rule gets fresh variables.

An inner rule's `Z` is separate from an outer rule's `Z`.

Unification connects the appropriate arguments between calls.

---
# All destinations 🧪

```prolog
?- reachable(a, X).
```

Predict every answer using the original fact and clause order.

---
# All destinations
## contd.

The answers appear as `b`, `d`, `c`, `e`.

The first clause supplies both direct neighbours.

Then the second clause supplies the longer routes.

---
# Why `b` and `d` come first

The first clause asks only for `edge(a, X)`.

On backtracking, it supplies both matching edge facts.

Only after that clause is exhausted does the next clause run.

---
# Why `c` and `e` follow

The recursive clause first tries the edge to `b`.

From `b`, it establishes reachability to `c`.

It later tries the edge to `d`, which leads to `e`.

---
# The graph and the search

The domain graph contains places and edges.

The search explores goals, rule applications and alternatives.

The same place or goal may occur repeatedly during the search.

---
# Ordinary Prolog search

For these clauses, Prolog selects goals from left to right.

It tries matching clauses in program order.

It explores a branch before returning to its alternatives.

---
# A change in clause order

```prolog
recursive_first(X, Y) :-
    edge(X, Z), recursive_first(Z, Y).
recursive_first(X, Y) :- edge(X, Y).
```

This version tries the recursive clause first.

---
# A change in clause order 🧪
## contd.

```prolog
?- recursive_first(a, X).
```

In our acyclic graph, does it finish? Which answers come first?

---
# A change in clause order
## contd.

It finishes, returning `c`, `e`, `b`, `d`.

Routes of length two appear before direct neighbours.

The query still has the same set of endpoint answers.

---
# The same relation, a different search

Reordering these pure clauses preserves their logical meaning.

It changes the procedure the interpreter follows.

Answer order and termination require their own analysis.

---
# Does Prolog find the shortest route?

Our recursive-first example already returns longer routes first.

Ordinary depth-first search does not promise shortest routes.

A search strategy is a substantive part of an algorithm.

---
# One new edge

Return to the original `reachable/2` definition, with the base clause first.

Add this fact to a copy of the original graph:

```prolog
edge(c, a).
```

---
# What changed in the graph?

There is now a cycle through `a`, `b`, `c`, and back to `a`.

We can traverse that cycle repeatedly.

The route from `a` through `d` to `e` still exists.

---
# A surprising prediction 💬

```prolog
?- reachable(a, e).
```

Will the same program still find the route?

---
# The search enters the cycle

The direct-edge checks to `e` fail at `a`, `b` and `c`.

The recursive goals are `reachable(a,e)`, then `reachable(b,e)`, then `reachable(c,e)`.

The next call repeats `reachable(a,e)`.

---
# The untried alternative

The branch through `b` keeps generating more work.

Depth-first search never returns to the alternative edge from `a` to `d`.

The route to `e` exists, but this query does not reach its proof.

---
# What does the loop mean?

It does not establish that `e` is unreachable.

It shows that this search procedure gets stuck on an infinite branch.

An existing finite proof and a terminating search are different matters.

---
# Three observable outcomes

Success supplies a proof, possibly with bindings.

Finite failure exhausts the alternatives without finding a proof.

Search may run forever before the first answer, or while seeking another answer.

---
# A bounded live demonstration 🎬

In SWI-Prolog, run the cyclic example with a time limit:

```prolog
?- call_with_time_limit(1, reachable(a, e)).
```

The timeout raises `time_limit_exceeded`. It does not answer `false`.

---
# A base case is not a guarantee

Our cyclic example already has a base case first.

The search can repeatedly enter recursive calls whose base case fails.

We must explain how the selected calls eventually stop or finish.

---
# Finite answers, infinite attempts

This graph has five places, so there are at most 25 endpoint pairs.

There are nevertheless arbitrarily long walks around the cycle.

A naive search can repeat proof attempts without discovering new pairs.

---
# Ways to change the computation

A search can track the places already visited on the current route.

A tabled evaluator can reuse subgoals and their answers.

These are different techniques with different information to maintain.

---
# A look ahead: tabling

For this finite reachability problem, tabling can avoid endlessly re-expanding cycles.

Repeated calls share recorded answers instead.

We will keep the implementation details outside today's core exercise.

---
# Recursion and termination

Recursion can describe a terminating computation.

Our original acyclic graph gives terminating reachability queries.

The rules, data, query and evaluation strategy all matter.

---
# Back to finite-state machines

A fixed finite graph has a finite reachability relation.

It is possible to precompute those reachable pairs.

Using recursion here does not prove that this particular graph problem needs unbounded memory.

---
# A reverse question 🧪

Return to the original acyclic graph.

```prolog
?- reachable(X, e).
```

Predict the endpoint bindings and their order.

---
# A reverse question
## contd.

The answers are `X = d`, then `X = a`.

The first clause finds the direct predecessor `d`.

The recursive clause establishes the longer route starting at `a`.

---
# Different proofs, the same answer 🧪

Use the original acyclic graph, then add `edge(c, e).`.

How many proofs establish `reachable(a, e)`?

Write the route used by each proof.

---
# Different proofs, the same answer
## contd.

There are two proofs, using `a`, `b`, `c`, `e` and `a`, `d`, `e`.

Both establish the same endpoint pair `(a, e)`.

Ordinary search can return that answer twice.

---
# The answer stream 🧪

Keep the acyclic graph with the added edge from `c` to `e`.

```prolog
?- reachable(a, X).
```

Predict the complete answer stream, including repetitions.

---
# The answer stream
## contd.

The stream is `b`, `d`, `c`, `e`, `e`.

The two proofs of reachability to `e` survive separately in the search.

A relation's set of pairs and an interpreter's answer stream are distinct.

---
# Explaining a computation 🧪

Work in pairs. Choose one of today's queries.

State the expected logical answer and trace the actual search.

Explain where the search succeeds, finitely fails or repeats a goal. **8 minutes.**

---
# A model explanation

For the cyclic query `reachable(a, e)`, a proof exists through `d`.

The chosen search instead repeats calls through `a`, `b` and `c`.

It never returns to the alternative through `d`.

---
# Before you leave 🧪

- What makes a rule recursive?
- Does a base clause guarantee termination?
- Can one endpoint binding have several proofs?

---
# Before you leave
## contd.

- Its body calls the relation it defines, directly or indirectly.
- No. The selected search may keep following an infinite branch.
- Yes. Different routes can establish the same pair.

---
# Why Prolog belongs in this course

We have made relations and rules executable.

We have separated a program's logical meaning from its search behaviour.

We can now explain why a computation succeeds, fails or loops.

---
# Connections we will use again

Recursive definitions also appear in grammars and programs over structured data.

Search order will matter when we compare ways of recognising input.

Each later language or parser needs its own execution rules.

---
# Reading

[Simply Logical: Logic Programming and Prolog](https://book.simply-logical.space/src/text/1_part_i/3.0.html)

[Simply Logical: Recursion](https://book.simply-logical.space/src/text/1_part_i/1.2.html)

Today's graphs and query exercises are our worked teaching examples.

---
# Demonstration references

[SWI-Prolog: Time-limited calls](https://www.swi-prolog.org/pldoc/man?predicate=call_with_time_limit/2)

[SWI-Prolog: Tabling and non-termination](https://www.swi-prolog.org/pldoc/man?section=tabling-non-termination)

The timeout and tabling discussion use SWI-Prolog facilities.

---
# Questions 💬

When does a logical description become an effective procedure?

Which part of today's answer depended on the relation, and which on the search?
===
title: Finishing Prolog · Git and GitHub
author: Josef Pospíšil
date: 2026-11-10
---
# Finishing Prolog · Git and GitHub

EIEC4E / INFOAN1 · Theoretical Informatics

Lecture 6 · 10 November 2026

---
# Three things to leave with

Explain why a Prolog search can miss a proof.

Decide which changes belong in a Git commit.

Push that commit and find it on GitHub.

---
# Today’s route

Close Prolog with one graph and two search orders.

Then make two edits to a notes file and follow them from your editor to GitHub.

---
# Part 1: Closing Prolog

Why was Prolog worth studying?

It made the difference between a description and an execution visible.

---
# Why Prolog? 💬

If the rules already say what is true, what work is left for the interpreter?

---
# Why Prolog?
## contd.

The interpreter still has to find a proof.

It selects goals, tries clauses and returns to alternatives when a branch fails.

An answer can exist even when that search never reaches it.

---
# Our graph

```prolog
edge(a, b).
edge(b, c).
edge(a, d).
edge(d, e).
```

Keep this fact order when predicting the execution.

---
# Our recursive rule

```prolog
reachable(X, Y) :- edge(X, Y).

reachable(X, Y) :-
    edge(X, Z),
    reachable(Z, Y).
```

The first clause uses one edge. The second uses an edge and a further walk.

---
# What does reachable mean?

`reachable(X,Y)` means there is a directed walk of **at least one edge** from `X` to `Y`.

That is the transitive closure, R⁺.

R* also includes walks of length zero.

---
# Which answers appear? 🧪

```prolog
?- reachable(a, X).
```

Predict all the bindings, in the order Prolog will report them.

Why do the first two appear before the others?

---
# Which answers appear?
## contd.

`X = b`, then `d`, then `c`, then `e`.

The direct-edge clause gives `b` and `d` first.

The recursive clause then explores the longer walks through each.

---
# What if we start at e? 🧪

On the original graph:

```prolog
?- reachable(e, X).
?- reachable(a, a).
```

Does either query succeed?

---
# What if we start at e?
## contd.

Both finitely fail.

There is no edge leaving `e`, and no walk of positive length from `a` back to `a`.

An empty walk would answer the second query only under R*.

---
# One new fact

Add this fact after the original four edge facts:

```prolog
edge(c, a).
```

The program now has a cycle through a, b and c.

---
# Is e still reachable from a? 🧪

```prolog
?- reachable(a, e).
```

First answer as a reader of the graph.

Then predict what the interpreter does.

---
# Is e still reachable from a?
## contd.

**The graph:** a → d → e is still a valid walk.

**The interpreter:** the first recursive branch follows a → b → c → a → … and keeps going.

The branch through d is never reached.

---
# Why the base clause does not rescue us

Each call first checks for a direct edge to e.

That check fails at a, b and c.

The recursive clause then selects the first available edge, returning to the same call pattern.

---
# Could we change the search? 💬

Keep exactly the same edge facts, but move `edge(a,d).` before `edge(a,b).`

What changes: the relation, the first answer, or both?

---
# Could we change the search?
## contd.

The relation is unchanged: the same walks exist.

The search tries a → d first and finds a proof using d → e.

That guarantees a first success for this query in this order. Asking for more proofs goes around the cycle and finds the same answer again, without end.

---
# A timeout is an observation

Optional SWI-Prolog demo on the original cyclic fact order:

```prolog
?- call_with_time_limit(1, reachable(a, e)).
```

If the limit is exceeded, SWI-Prolog raises `time_limit_exceeded`.

That tells us the search exceeded its time budget.

---
# Three outcomes to distinguish

**Success:** a proof was found.

**Finite failure:** the search finished without a proof.

**Nontermination:** the search continues without reaching a conclusion for the answer being sought.

---
# Exit from Prolog 🧪

Explain the cyclic example in two sentences.

1. What does the graph tell us?
2. What does the search order tell us?

---
# Exit from Prolog
## contd.

A walk from a to e exists through d.

The interpreter tries the branch through b first. That branch keeps returning to a, so the interpreter does not try the branch through d.

---
# Closing Prolog

A set of rules describes a relation.

An interpreter chooses how to search for answers.

To explain what happens, name both the rules and the search order.

---
# Part 2: Git and GitHub

Suppose you change a file twice and want to share only the first change.

How can you choose exactly what the next version contains?

---
# Git and GitHub

**Git** records versions and lets us compare them.

**GitHub** hosts repositories and gives people a place to share and review them.

We will use Git on our machines and GitHub to share the results.

---
# What is a repository?

A Git repository stores project history and references to versions.

A local clone usually gives you both the history and an editable working directory.

The repository on GitHub is another copy you can exchange changes with.

---
# Clone, fork and download

| Action | What you get |
|---|---|
| Clone | A local Git repository and working files |
| Fork | A new repository on GitHub related to another one |
| Download ZIP | A copy of files, without Git history |

Today’s demo repository: [pepe/culs-ti-git-demo](https://github.com/pepe/culs-ti-git-demo)

---
# Our demo task 🧪

Add two observations to `NOTES.md`:

1. Git commits the staged content.
2. Pushing shares commits with a remote.

We will record the observations in separate commits.

---
# Before the demo

The example assumes a demo repository you can write to.

Its checked-out branch is named `main`. Its GitHub remote is named `origin`.

Sign in with an approved GitHub method before class. Fork the demo repository and clone your fork.

---
# Get a local copy

```sh
git clone https://github.com/<your-account>/culs-ti-git-demo.git ti-demo
cd ti-demo
git status
```

Replace `<your-account>` with the account that holds your fork.

`git status` tells us where we are and whether there are changes.

---
# Where is this copy connected?

```sh
git remote -v
git branch --show-current
```

Check the actual remote URL and branch before pushing.

For this demo we expect `origin` and `main`.

---
# Three places to look

**Working tree:** files as they are now in your editor.

**Staging area:** the content selected for the next commit.

**Local history:** commits already recorded by Git.

GitHub is reached by a separate network operation.

---
# Make the first edit 🧪

Open the existing `NOTES.md` and add this line:

```text
Git commits the staged content.
```

Save the file. Before running any other command, predict what has changed.

---
# Make the first edit
## contd.

The working file changed.

The staging area and local commit history still have their previous contents.

The GitHub copy is untouched by this edit.

---
# Inspect the edit

```sh
git status --short
git diff -- NOTES.md
```

For a tracked file changed only in the working tree, short status shows:

```text
 M NOTES.md
```

The second column marks the working tree.

---
# Stage the first edit

```sh
git add NOTES.md
git diff --cached -- NOTES.md
```

`git add` copies the current content into the staging area.

Read the staged diff before committing.

---
# Edit again after staging 🧪

Now add this second line and save the file:

```text
Pushing shares commits with a remote.
```

Do not stage it yet.

Which line would `git commit` record now?

---
# Edit again after staging
## contd.

Only the first line is staged.

The second line exists in the working tree but was added after `git add`.

```text
MM NOTES.md
```

The file has both staged and unstaged changes.

---
# Two diffs, two questions

```sh
git diff --cached -- NOTES.md
git diff -- NOTES.md
```

The first shows what is staged relative to the last commit.

The second shows what the working file adds beyond what is staged.

---
# Record the first checkpoint

```sh
git commit -m "Explain what Git commits"
git log -1 --oneline
git status --short
```

The latest commit records the first note.

The note about pushing is still an unstaged edit.

---
# What would GitHub show now? 💬

You have a new local commit.

You refresh the repository page on GitHub before pushing.

Will the first note appear there?

---
# What would GitHub show now?
## contd.

GitHub still shows the remote branch’s previous version.

The new commit is in your local repository.

Push it when you want the remote branch to include it.

---
# Publish the first commit

```sh
git push origin main
```

Check the same branch on GitHub and inspect the commit.

The first note is now in that remote branch if the push succeeded.

The unstaged note about pushing stays local.

---
# Publish the second commit 🧪

Stage just `NOTES.md` again.

Inspect what will go into the second commit.

Record it, push it and find it on GitHub.

---
# Publish the second commit
## contd.

```sh
git add NOTES.md
git diff --cached -- NOTES.md
git commit -m "Explain what pushing shares"
git push origin main
```

The remote branch now has both commits, with one change in each.

---
# Why two commits?

Each commit has one clear purpose and a message that names it.

A reviewer can inspect each observation separately.

Use the same pattern for code and the tests that explain its behaviour.

---
# A new file is different

A newly created file can appear as `??` in short status.

Plain `git diff` does not show its contents while it is untracked.

Review the file, stage it by name, then inspect the staged diff.

---
# When your push is refused

Check the remote URL, branch and your write access.

If the remote branch has changes you do not have, stop and inspect what changed before trying again.

For this exercise, use one writer per demo branch.

---
# What can a reviewer reproduce? 💬

You ran a test successfully, but its file is still untracked.

You pushed your latest commit and gave someone the link.

Will their fresh clone have the test?

---
# What can a reviewer reproduce?
## contd.

No. The fresh clone gets the history available from the remote.

Review `git status`, commit the test file and push the commit.

Give your reviewer the commit ID so they know which version you tested.

---
# Your Git loop

```text
edit → inspect → stage → review → commit → push
```

Use `git status` whenever you are unsure where the change is.

In the seminar, repeat the loop once on your fork of the practice repository.

---
# Find the two commits on GitHub

Open the same repository and choose the branch you pushed.

Open its commit history and select each of your two commits.

Look for the message, commit ID and changed lines.

---
# Inspect the last commit locally

```sh
git log -2 --oneline
git show HEAD -- NOTES.md
```

The log lists the two commit messages.

`git show` displays the change to `NOTES.md` in the current commit.

---
# Which command answers which question? 🧪

What changed in the working file since staging?

What is staged for the next commit?

What did I already record in the latest commit?

---
# Which command answers which question?
## contd.

```sh
git diff -- NOTES.md
git diff --cached -- NOTES.md
git show HEAD -- NOTES.md
```

These are three different comparisons. An empty diff can be a correct answer.

---
# Optional: another copy receives the work

Use a second clone of the demo repository.

Check that it contains the two notes you pushed.

In the second clone, add this line, commit it and push it:

```text
A commit ID identifies a specific commit.
```

---
# Does the first clone update itself? 💬

The third note is visible on GitHub.

You return to the first clone and open `NOTES.md`.

Will that file already contain the third note?

---
# Does the first clone update itself?
## contd.

No. On a clean `main`, pull the new commit:

```sh
git pull --ff-only origin main
git log -1 --oneline
```

`--ff-only` stops if this clone has commits of its own.

---
# Seminar checkpoint 🧪

Fork [pepe/culs-ti-git-practice](https://github.com/pepe/culs-ti-git-practice), clone your fork and edit `CHECKPOINT.md`.

Use `git status` and the staged diff before committing.

Push the commit, open it on GitHub and show your partner the exact lines it contains.

---
# Before you leave 💬

You committed a change, but it is still absent on GitHub.

Where is the commit, and what should you check before sharing it?

---
# Before you leave
## contd.

The commit is in your local repository.

Check the remote and the branch, then push to the intended remote branch.

On GitHub, open that branch and verify the commit.

---
# References

[Simply Logical: Logic Programming and Prolog](https://book.simply-logical.space/src/text/1_part_i/3.0.html)

[SWI-Prolog: Time-limited calls](https://www.swi-prolog.org/pldoc/man?predicate=call_with_time_limit/2)

[Pro Git: Recording changes](https://git-scm.com/book/en/v2/Git-Basics-Recording-Changes-to-the-Repository)

[GitHub: About remote repositories](https://docs.github.com/en/get-started/git-basics/about-remote-repositories)
===
title: Janet essentials and a two-state DFA
author: Josef Pospíšil
date: 2026-11-24
---

# Janet essentials and a two-state DFA

EIEC4E / INFOAN1 · Theoretical Informatics

24 November 2026 · Josef Pospíšil

---
# Today’s destination

By the end, we will run a machine that decides whether a string contains an even number of `1`s.

We’ll learn just enough Janet to write and explain that program.

---
# A familiar machine, a new tool

We already know how to follow arrows by hand.

In Janet, we can represent those arrows as data and look up the next state.

---
# Two ways to run Janet

```sh
janet
janet parity.janet
```

The first opens the interactive prompt (REPL).

The second runs a saved file. Try the first command now.

---
# A first expression

```janet
(+ 2 3)
```

Read it as: call `+` with arguments `2` and `3`.

The REPL shows the resulting value: `5`.

---
# Function first

```janet
(+ 2 3)
(* 2 3)
```

In a call, the function goes first. Spaces separate the pieces.

---
# A nested call 🧪

```janet
(+ 2 (* 3 4))
```

Which result becomes an argument to `+`?

---
# A nested call

## contd.

```janet
(* 3 4)       # 12
(+ 2 12)      # 14
```

The inner call supplies the second argument to `+`.

---
# Seeing a value in a script

```janet
(print (+ 2 3))  # displays 5
```

The REPL shows a result for you. A script can use `print` to display it.

`#` starts a comment that runs to the end of the line.

---
# Numbers and strings

```janet
0
"0"
"01"
```

`0` is a number. With quotes, we have a string.

`"01"` keeps the zero at the front because it is text.

---
# Are these equal? 🧪

```janet
(= 0 "0")
```

Predict before evaluating.

---
# Are these equal?

## contd.

```janet
(= 0 "0")  # false
```

The values have different types. We’ll keep lookup keys and input values in the same representation.

---
# Naming a value

```janet
(def start :even)
```

`def` binds a name. Here, `start` refers to the keyword `:even`.

---
# Keywords as state labels

```janet
:even
:odd
```

A keyword is a value we can use as a label.

The labels name two possible states. They do not carry out any transitions.

---
# A binding that changes

```janet
(var state start)
(set state :odd)
(print state)
```

`var` creates a binding we can change. `set` changes its current value.

---
# Which value changed? 🧪

```janet
(def start :even)
(var state start)
(set state :odd)
```

What are `start` and `state` now?

---
# Which value changed?

## contd.

`start` is `:even`. `state` is `:odd`.

Changing the current state leaves the start state available for the next run.

---
# A question that returns a Boolean

```janet
(= :even :even)  # true
(= :odd :even)   # false
```

We can ask this exact question at the end of the DFA run.

---
# Choosing a result

```janet
(if (= state :even)
  "accept"
  "reject")
```

`if` evaluates the condition and selects one branch.

---
# Which branch runs? 🧪

```janet
(if (= :odd :even)
  "accept"
  "reject")
```

---
# Which branch runs?

## contd.

This evaluates to `"reject"`. The equality is `false`.

---
# Naming a function

```janet
(defn is-even-state? [state]
  (= state :even))
```

`defn` defines a function. The brackets name its parameters.

Here the last expression supplies the return value.

---
# Calling our function

```janet
(is-even-state? :even)  # true
(is-even-state? :odd)   # false
```

The argument becomes the local `state` for that call.

---
# A small dictionary

```janet
(def sample-row {48 :even 49 :odd})
```

The braces group key–value pairs. This immutable dictionary describes one row of the machine.

---
# One lookup 🧪

```janet
(get sample-row 49)
```

Which value belongs to key `49`?

---
# One lookup

## contd.

```janet
(get sample-row 49)  # :odd
```

A lookup returns the value associated with the key.

---
# A missing key

```janet
(get sample-row 50)  # nil
```

`nil` means the lookup found no entry here.

Later, we’ll use it to catch input outside the alphabet.

---
# Reading the input one item at a time

```janet
(each byte "01"
  (print byte))
```

`each` runs the body once for every byte in the string.

---
# What does the loop print? 🧪

```janet
(each byte "01" (print byte))
```

Two values, in order. What are they?

---
# What does the loop print?

## contd.

```text
48
49
```

Janet iterates over string bytes. ASCII `0` is byte `48`; ASCII `1` is byte `49`.

---
# What does an empty loop do? 🧪

```janet
(each byte "" (print byte))
```

---
# What does an empty loop do?

## contd.

It prints nothing. The body runs zero times.

A machine that starts in `:even` therefore stays there on empty input.

---
# The physical machines

Put state cards on the floor. Read one symbol at a time.

First: words ending in `01`. Second: words with an even number of `1`s.

Josef demonstrates first. A student takes over.

---
# Ends in 01: when do we decide? 🧪

Walk `010` with the three-state suffix machine.

Does reaching the accepting state after `01` settle the answer?

---
# Ends in 01: when do we decide?

## contd.

No. For `010`, the states are: no useful suffix → trailing `0` → trailing `01` → trailing `0`.

The final state is not accepting.

---
# Even number of 1s

The two cards say **even** and **odd**.

On `0`, stay where you are. On `1`, move to the other card.

Start on **even** because no symbols have been read.

---
# Trace 101 on the floor 🧪

Say the state before reading the word and after each of its three symbols.

Does the machine accept?

---
# Trace 101 on the floor

## contd.

Even → odd → odd → even.

It accepts after the last `1`. The `0` did not change parity.

---
# A state summarises the prefix

After each step, `:even` means we have seen an even number of `1`s so far.

`:odd` means we have seen an odd number.

That is all the information we need for the next step.

---
# The parity transition table

| Current state | Read `0` | Read `1` |
|---|---|---|
| `:even` | `:even` | `:odd` |
| `:odd` | `:odd` | `:even` |

Start: `:even`. Accepting set: `{even}`.

---
# Why do we need two states? 🧪

Could we recognise the same language with only one state?

Compare the empty word `ε` with the word `1`.

---
# Why do we need two states?

## contd.

The empty word accepts and `1` rejects.

With only one state, both inputs end in that same state and must receive the same decision. Two states are necessary here.

---
# The five parts of this DFA

**States:** even and odd. **Alphabet:** Σ = {0, 1}.

**Start:** even. **Accepting set:** F = {even}.

**Transition function:** δ(state, symbol) is the entry in the table.

---
# The table as Janet data

```janet
(def start :even)
(def transitions
  {:even {48 :even 49 :odd}
   :odd  {48 :odd  49 :even}})
```

The outer keys name the states. Each row maps the two input bytes to their destination states.

---
# The lookup in two expressions

```janet
(def row (get transitions :even))
(get row 49)  # :odd
```

First choose the row, then choose the column.

---
# Read a different cell 🧪

```janet
(get (get transitions :odd) 48)
```

Which row and column does this read?

---
# Read a different cell

## contd.

The `:odd` row and the `48` column, corresponding to `0`.

The result is `:odd`; a zero preserves parity.

---
# A valid rejection and invalid input

`"1"` is a valid word over Σ. Its final state is odd, so the DFA rejects it.

`"10x"` is outside Σ*. The program reports an error instead of pretending it is a binary word.

---
# One step in Janet

```janet
(defn step [state byte]
  (def next-state (get (get transitions state) byte))
  (if (= next-state nil)
    (error "Expected 0 or 1")
    next-state))
```

This reads one table cell. The only extra check is whether that cell is missing.

---
# Reading the whole word

```janet
(defn final-state [input]
  (var state start)
  (each byte input
    (set state (step state byte)))
  state)
```

Start anew for each call, apply one transition per byte, and return the last state.

---
# Where should acceptance be checked? 🧪

Imagine checking immediately after the first `0` in `"01"`.

What answer would we give too soon?

---
# Where should acceptance be checked?

## contd.

We are still even after `0`, but the remaining `1` makes us odd.

`"01"` rejects under the parity rule. Check acceptance only after all bytes have been read.

---
# The acceptance function

```janet
(defn accepts? [input]
  (= (final-state input) :even))
```

The table describes the moves. The runner finds the final state. The acceptance test checks that state.

---
# Empty and one-symbol words 🧪

Predict `accepts?` for `""`, `"0"` and `"1"`.

Give a reason for each result.

---
# Empty and one-symbol words

## contd.

`""` → `true`: no move, so the machine stays even.

`"0"` → `true`: zero preserves even parity.

`"1"` → `false`: one move takes us to odd.

---
# One more 1 🧪

Predict `accepts?` for `"101"` and `"1011"`.

What happens on the final additional bit?

---
# One more 1

## contd.

`"101"` → `true`; the final state is even.

`"1011"` → `false`; the additional `1` flips it to odd.

---
# A character outside the alphabet 🧪

What happens if we call `(accepts? "10x")`?

Which part of the code notices the problem?

---
# A character outside the alphabet

## contd.

The machine reaches `:odd` after `10`. The row has no key for the byte of `x`.

`step` sees `nil` and raises `Expected 0 or 1`.

---
# Complete program: data and one transition

```janet
(def start :even)
(def transitions
  {:even {48 :even 49 :odd}
   :odd  {48 :odd  49 :even}})

(defn step [state byte]
  (def next-state (get (get transitions state) byte))
  (if (= next-state nil)
    (error "Expected 0 or 1")
    next-state))
```

---
# Complete program: run and accept

Save both complete-program slides in order in `parity.janet`, then run `janet parity.janet`.

```janet
(defn final-state [input]
  (var state start)
  (each byte input
    (set state (step state byte)))
  state)

(defn accepts? [input]
  (= (final-state input) :even))

(print (accepts? ""))
(print (accepts? "101"))
(print (accepts? "1011"))
```

---
# Live run

```sh
janet parity.janet
```

Expected output, one value per line:

```text
true
true
false
```

---
# Where are the five DFA parts in the program? 🧪

Point to the states, alphabet, start state, accepting set and transition function in the complete program.

---
# Where are the five DFA parts in the program?

## contd.

The outer keys name the states. The row keys encode the alphabet. `start` sets the initial state. `accepts?` checks the only accepting state, `:even`. `transitions` and `step` implement δ.

---
# References

[Janet: Bindings](https://janet-lang.org/docs/bindings.html) · [Functions](https://janet-lang.org/docs/functions.html)

[Data structures](https://janet-lang.org/docs/data_structures/index.html) · [Strings](https://janet-lang.org/docs/strings.html) · [Looping](https://janet-lang.org/docs/loop.html)
===
title: From DFA to transducers
author: Josef Pospíšil
date: 2026-12-01
---
# From DFA to transducers

EIEC4E / INFOAN1 · Theoretical Informatics

1 December 2026 · Josef Pospíšil

---
# Today’s question

The parity DFA tells us whether the number of `1`s is even at the end.

What if we want the parity **after every bit**?

---
# The seminar starting point

```sh
janet labs/janet-dfa/parity.janet
```

Open your seminar implementation. We will reuse its transition lookup and state loop.

---
# Warm-up: trace 101 🧪

Start in even. Give the state after each bit and the final DFA decision.

---
# Warm-up: trace 101

## contd.

Even → odd → odd → even. The DFA accepts.

The zero preserves the parity reached after the first `1`.

---
# Warm-up: the empty word 🧪

Does the DFA accept ε (`""` in Janet)?

---
# Warm-up: the empty word

## contd.

Yes. It consumes no symbols and stays in the accepting start state.

---
# What the state remembers

Even and odd describe the number of `1`s in the prefix already read.

A `0` preserves parity. A `1` flips it.

---
# The existing transition table

| State | `0` | `1` |
|---|---|---|
| Even | Even | Odd |
| Odd | Odd | Even |

---
# Two words, one DFA answer 🧪

Compare `01` and `10`.

Where does each run finish? Do they take the same route?

---
# Two words, one DFA answer

## contd.

`01`: even → even → odd.

`10`: even → odd → odd.

Both reject. Their intermediate states differ.

---
# Two words, two output strings 🧪

Report the parity after each bit as `E` or `O`.

What should `01` and `10` produce?

---
# Two words, two output strings

## contd.

`01` → `EO`

`10` → `OO`

Their outputs reveal a difference the final decision hides.

---
# A transducer produces output

The input is still a string of bits.

The result for this machine is a string over the output alphabet Γ = {E, O}.

---
# The Mealy rule

The **current state and input symbol** determine the next state and the output symbol.

In today’s machine, each transition emits exactly one symbol.

---
# Two functions on the same pair

`δ(q, a)` gives the next state.

`λ(q, a)` gives the output on that transition.

Here `q` is the current state and `a` is the next input symbol.

---
# How to read an edge

An edge labelled `1 / O` consumes `1` and emits `O`.

If the edge goes from even to odd, its destination is odd.

---
# Our parity convention

`E` or `O` reports parity **after** consuming the current bit.

The first output appears only after the first bit.

---
# Fill the Mealy table 🧪

Give `(next state, output)` for each cell.

| State | `0` | `1` |
|---|---|---|
| Even | ? | ? |
| Odd | ? | ? |

---
# Fill the Mealy table

## contd.

| State | `0` | `1` |
|---|---|---|
| Even | Even, `E` | Odd, `O` |
| Odd | Odd, `O` | Even, `E` |

---
# A loop can still emit 🧪

In state odd, read a `0`.

Does the machine move to a different state? Does it emit anything?

---
# A loop can still emit

## contd.

It remains odd and emits `O`.

One input was consumed and one transition was taken.

---
# One trace, two things to record

For each input bit, record the source state, the destination state and the emitted symbol.

Read the output column from top to bottom.

---
# Trace 101 🧪

Start even. Track the output as well as the state.

How does the output compare with the final DFA decision?

---
# Trace 101

## contd.

| Bit | State after reading | Output |
|---|---|---|
| `1` | Odd | `O` |
| `0` | Odd | `O` |
| `1` | Even | `E` |

Mealy output: `OOE`. DFA decision: accept.

---
# What does Mealy emit on ε? 🧪

The start state is even.

Should the output be `E` or the empty string?

---
# What does Mealy emit on ε?

## contd.

The output is the empty string. The start state is occupied, but no transition occurs.

---
# The existing Janet loop

```janet
(defn final-state [input]
  (var state start)
  (each byte input
    (set state (step state byte)))
  state)
```

The state update already does the part we need.

---
# Bytes and state labels

Keep the same representations as in the seminar:

- Input `0` and `1` arrive from `each` as byte values `48` and `49`.
- The states are `:even` and `:odd`.

---
# Output from the destination in this example

```janet
(defn parity-symbol [state]
  (if (= state :even) "E" "O"))
```

Call this with the state you just entered. The one-state copier later will show why this shortcut is specific to parity.

---
# A place to collect the output

```janet
(def output @"")
```

The `@` makes a mutable buffer. Give each call a fresh empty buffer.

---
# Appending one symbol

```janet
(def output @"")
(buffer/push-string output "O")
(buffer/push-string output "E")
```

Each call appends to the same buffer. No `set` is needed because the buffer itself changes.

---
# What string did we build? 🧪

```janet
(def output @"")
(buffer/push-string output "O")
(buffer/push-string output "E")
(string output)
```

---
# What string did we build?

## contd.

The result is `"OE"`. We use `(string output)` at the end to return the collected text as a string.

---
# Where the append belongs

```janet
(each byte input
  (set state (step state byte))
  (buffer/push-string output (parity-symbol state)))
```

First take the transition. Then report the parity of the new state.

---
# What if we append first? 🧪

For input `1`, suppose the loop appends the parity symbol **before** updating the state.

Which wrong output would it produce?

---
# What if we append first?

## contd.

It would emit `E` from the start state. Our convention requires `O`, the parity after the bit.

---
# Complete Mealy function

Append this to the seminar file, after `start` and `step`.

```janet
(defn parity-symbol [state]
  (if (= state :even) "E" "O"))

(defn mealy-parity [input]
  (var state start)
  (def output @"")
  (each byte input
    (set state (step state byte))
    (buffer/push-string output (parity-symbol state)))
  (string output))
```

---
# Predict before running 🧪

```janet
(mealy-parity "")
(mealy-parity "101")
(mealy-parity "1011")
```

---
# Predict before running

## contd.

`""` → `""`

`"101"` → `"OOE"`

`"1011"` → `"OOEO"`

---
# The live check

```janet
(print "[" (mealy-parity "") "]")
(print "[" (mealy-parity "101") "]")
(print "[" (mealy-parity "1011") "]")
```

The display brackets make the empty result visible. They are not part of the output.

---
# Expected terminal output

```text
[]
[OOE]
[OOEO]
```

If you kept the seminar’s checks, `All five DFA checks passed.` appears first.

---
# Invalid input is a different case 🧪

Call `(mealy-parity "10x")` separately.

Should it return `"OO"`?

---
# Invalid input is a different case

## contd.

No. `step` raises an error at `x` (`Expected 0 or 1` in the lecture baseline; the seminar starter words it differently). The function returns no output string. Its buffer was local to that call.

---
# Pause

5 minutes

---
# Moore: output belongs to a state

Keep the same parity transitions.

Assign output `E` to even and `O` to odd. The output function is now `λ(q)`.

---
# The Moore timing convention

For this lecture, emit the start state’s symbol first, then the symbol of each state entered.

Some presentations omit the initial observation. Say which convention you are using before comparing traces.

---
# Moore on the empty word 🧪

Before reading any input, the machine occupies even.

Under today’s convention, what do Moore and Mealy each emit on ε?

---
# Moore on the empty word

## contd.

Moore emits `E` from the initial state.

Mealy emits the empty string because no edge is taken.

---
# Moore on 101 🧪

Write down the state sequence including the start state. Replace each state with its output.

What was the Mealy result for the same word?

---
# Moore on 101

## contd.

Even → odd → odd → even.

Moore: `EOOE`. Mealy: `OOE`.

---
# Output length in today’s machines

For n input symbols:

- Mealy: n output symbols.
- Moore, with the initial output included: n + 1.

---
# What changed in the code? 🧪

To obtain today’s Moore parity output, where would you add one append to the Janet function?

---
# What changed in the code?

## contd.

Append the start state’s label **before** the loop. Then append the destination label after each transition as before.

This works because the parity Mealy labels already agree with the destination states’ outputs.

---
# Optional live edit: Moore timing

```janet
(def output @"")
(buffer/push-string output (parity-symbol state))
(each byte input
  (set state (step state byte))
  (buffer/push-string output (parity-symbol state)))
```

Use this fragment after `(var state start)`. Return `(string output)` as before.

---
# What the parity example hides

Both edges that enter even emit `E`.

Both edges that enter odd emit `O`.

Can two edges entering the same state emit different symbols?

---
# A one-state bit copier 🧪

Design a Mealy machine that copies its input. You have one state, `q`, and alphabet `{0, 1}`.

What edge labels should it have?

---
# A one-state bit copier

## contd.

Two self-loops on `q`: `0 / 0` and `1 / 1`.

Each bit is emitted on the edge that consumes it.

---
# Trace the copier 🧪

What does the copier emit on `101` and on ε? Does the state ever change?

---
# Trace the copier

## contd.

`101` → `101`; ε → empty output.

The state is always `q`. The outgoing edge decides which bit to emit.

---
# Can one Moore state copy bits? 🧪

To make the comparison fair, ignore the initial Moore output. Can a **one-state** Moore machine then copy both inputs `0` and `1`?

---
# Can one Moore state copy bits?

## contd.

No. After either input it occupies the same state `q`, which has one fixed output. The two one-bit words must therefore receive the same output.

---
# The copier as a Mealy table

| Current state | Read `0`: next, output | Read `1`: next, output |
|---|---|---|
| `q` | `q`, `0` | `q`, `1` |

A general Mealy implementation can store both values in each cell.

---
# An optional two-state Moore copier 🧪

Ignoring the initial observation, how could two Moore states copy bits? Give the outputs and transitions.

---
# An optional two-state Moore copier

## contd.

Use states `q₀` and `q₁`, with outputs `0` and `1`. From either state, on `0` go to `q₀`; on `1` go to `q₁`. Choose `q₀` as start and omit its initial output. Every later state reports the last bit read.

---
# Three machines, three observations

| Machine | Where we look for its result |
|---|---|
| DFA | Final state: accept or reject |
| Mealy | Output on each transition taken |
| Moore | Output of the states visited, with timing stated explicitly |

---
# Exit exercise: input 11 🧪

Give the parity DFA’s decision, the parity Mealy output, and the parity Moore output with the initial observation included.

Explain why the three results differ.

---
# Exit exercise: input 11

## contd.

The states are even → odd → even.

**DFA:** accept. **Mealy:** `OE`. **Moore:** `EOE`.

---
# Reference baseline for the live demo

If a seminar copy is unfinished, use this baseline from Lecture 7 before appending the Mealy function.

```janet
(def start :even)
(def transitions
  {:even {48 :even 49 :odd}
   :odd  {48 :odd  49 :even}})

(defn step [state byte]
  (def next-state (get (get transitions state) byte))
  (if (= next-state nil)
    (error "Expected 0 or 1")
    next-state))
```

---
# References

Lecture 7: Janet essentials and a two-state DFA · [Seminar: a two-state DFA in Janet](https://github.com/pepe/culs-ti-git-practice/tree/main/labs/janet-dfa)

[Janet buffer operations](https://janet-lang.org/api/buffer.html) · [Janet looping](https://janet-lang.org/docs/loop.html)

===
title: Reading commands with PEG
author: Josef Pospíšil
date: 2026-12-08
---
# Reading commands with PEG

EIEC4E / INFOAN1 · Theoretical Informatics

From a match to a meaning

8 December 2026 · Josef Pospíšil

---
# One line, two questions

`done 120`

1. Is this a valid command?
2. What does it tell the program to do?

---
# Which lines are valid? 🧪

- `done 120`
- `done 0120`
- `done 120 more`

A task ID is positive and has no leading zero. The whole line must match.

---
# Which lines are valid?

## contd.

| Input | Verdict |
|---|---|
| `done 120` | Valid: ID 120 |
| `done 0120` | Invalid: leading zero |
| `done 120 more` | Invalid: extra token |

---
# A familiar recogniser: regex

```text
 *done +[1-9][0-9]* *
```

Use a **full match**. Read the pattern as spaces, the keyword, a required space separator, a positive ID, then optional spaces.

---
# The same regex, with a capture

```text
 *done +([1-9][0-9]*) *
```

The parentheses keep the matched digits. For `done 120`, group 1 is the text `"120"`.

---
# Recognition and output

A DFA could recognise this command language.

Taking text as input and producing useful output recalls a transducer. This parser will return a whole Janet dictionary.

---
# Build the recogniser in Janet

A **parsing expression grammar** (PEG) tells us how to match input by composing patterns.

Our first goal: reproduce the three verdicts, before capturing the ID.

---
# Start with a literal

```janet
(peg/match "done" "done 120")
# => @[]
```

The literal matches the first four bytes. `@[]` means success with no captures.

---
# What signals failure? 🧪

Predict these two calls:

```janet
(peg/match "done" "done")
(peg/match "done" "don")
```

---
# What signals failure?

## contd.

```janet
(peg/match "done" "done") # => @[]
(peg/match "done" "don")  # => nil
```

An empty array is still a successful match.

---
# Sequence: read from left to right

```janet
(peg/match '(* "done" " " "7") "done 7")
# => @[]
```

In a Janet PEG, `(* p q r)` matches the patterns in sequence. Here the leading quote passes the pattern as data.

---
# Require a separator

```janet
(some " ")
```

Match one or more ordinary spaces. This admits `done  7` as well as `done 7`. It does not admit a tab as a separator.

---
# Describe a positive ID

```janet
(* (range "19") (any (range "09")))
```

First digit: `1` through `9`. Remaining digits: zero or more from `0` through `9`.

Here `any` means zero or more repetitions.

---
# Name the ID pattern

```janet
(def done-prefix
  '{:id (* (range "19") (any (range "09")))
    :main (* "done" (some " ") :id)})
```

`:main` is the entry rule; `:id` refers to the named pattern.

---
# Will this fail yet? 🧪

```janet
(peg/match done-prefix "done 120 more")
```

Where does the pattern stop? What will Janet return?

---
# Will this fail yet?

## contd.

```janet
(peg/match done-prefix "done 120 more")
# => @[]
```

The pattern stops after `120`. It has matched a prefix. It never asked whether any input remained.

---
# Require the whole line

```janet
(def done-match
  '{:s (some " ")
    :_ (any " ")
    :id (* (range "19") (any (range "09")))
    :main (* :_ "done" :s :id :_ -1)})
```

Allow outer spaces, then use `-1` to require end of input.

---
# Check the boundary cases

```janet
(peg/match done-match "  done  120  ") # => @[]
(peg/match done-match "done 0")        # => nil
(peg/match done-match "done 0120")     # => nil
(peg/match done-match "done 120 more") # => nil
```

---
# What did we learn from the match?

The grammar says the line is valid, but `@[]` does not tell us which task to mark done.

Keep the recognition rules. Change what the grammar hands back.

---
# Stage 1: capture the digits as text

```janet
(def done-text
  '{:s (some " ")
    :_ (any " ")
    :id (* (range "19") (any (range "09")))
    :main (* :_ "done" :s (capture :id) :_ -1)})
```

---
# What does this capture keep? 🧪

```janet
(peg/match done-text "  done  120  ")
```

Do we get the whole line, the padded ID, or just the digits?

---
# What does this capture keep?

## contd.

```janet
(peg/match done-text "  done  120  ")
# => @["120"]
```

The ID rule matched the digits. The surrounding rules matched the spaces.

---
# Stage 2: read the ID as a number

In the same rule, replace:

```janet
(capture :id)
```

with:

```janet
(number :id)
```

The character pattern stays in `:id`. The conversion happens as part of the match.

---
# Add a command name to the result

After matching the literal `"done"`, use:

```janet
(constant :done)
```

This adds the keyword `:done` to the captures without consuming input. With the numeric capture we now have `@[:done 120]`.

---
# Stage 3: build the result

```janet
(defn done-result [command id]
  {:command command :id id})
```

The PEG operator `(/ pattern function)` calls the function with the pattern's captures and replaces them with its result.

---
# Put the pieces together

```janet
(def done-grammar
  (peg/compile
    ~{:s (some " ")
      :_ (any " ")
      :id (* (range "19") (any (range "09")))
      :main (/ (* :_ "done" (constant :done)
                  :s (number :id) :_ -1)
               ,done-result)}))
```

`~` quotes the grammar; the comma inserts the function value.

---
# Keep the interface small

```janet
(defn parse-done [line]
  (first (peg/match done-grammar line)))

(parse-done "done 120")      # => {:command :done :id 120}
(parse-done "done 120 more") # => nil
```

The grammar produces one dictionary capture. The outer function just takes it.

---
# Did we change the language? 🧪

Compare the three stages on our demo inputs:

1. No captures
2. ID as text
3. One dictionary

Which verdicts change?

---
# Did we change the language?

## contd.

None of these verdicts change. Valid inputs still match; malformed inputs still fail.

For `done 120`, the successful match now carries more useful data:

`@[]` → `@["120"]` → one captured dictionary.

---
# Break

When we come back:

`list week` · `list weekly` · `list #week`

---
# Where does the word end? 🧪

In each line, is `week` a range, a tag name, or neither?

- `list week`
- `list weekly`
- `list #week`

---
# Where does the word end?

## contd.

- `list week`: range `:week`.
- `list weekly`: invalid; `week` is only a prefix of `weekly`.
- `list #week`: tag name `"week"`; no range.

---
# A reusable whole-word rule

After consuming the token, check that the next byte is a space or that we reached the end.

```janet
:word-end (+ (look " ") -1)
```

The check consumes neither a space nor another token.

---
# Let the separator consume the space

A boundary check asks what comes next.

The separator rule consumes one or more spaces when there is another token. Keeping those roles separate lets both rules be reused.

---
# Ordered choice

```janet
(+ p q)
```

Try `p`. If it fails, try `q` at the original position. If `p` succeeds, this choice is settled.

Think of `+` here as ordered alternatives; it is not the regex repetition operator.

---
# Duration forms

| Form | Example | Value |
|---|---|---|
| `Nh` | `1h` | 60 minutes |
| `Mm` | `30m` | 30 minutes |
| `NhMm` | `1h30m` | 90 minutes |

`N` and `M` stand for one or more digits.

---
# The prefix trap 🧪

Suppose the choice tries `Nh` before `NhMm`, and the end check is **after** the choice.

For `1h30m`, what does the choice consume? What does the whole pattern return?

---
# The prefix trap

## contd.

`Nh` succeeds on `1h`. The choice returns with `30m` unread.

The end check fails. The whole pattern fails. It does not reopen the choice.

---
# See the difference with literals

```janet
(peg/match '(* (+ "1h" "1h30m") -1) "1h30m")
# => nil

(peg/match '(* (+ "1h30m" "1h") -1) "1h30m")
# => @[]
```

This isolates the choice. The assignment needs patterns for arbitrary digits.

---
# Put the boundary where it belongs

For these forms, try `NhMm` before `Nh`.

Placement matters too: if a boundary check is **inside** a short alternative, that alternative can fail before the choice commits.

---
# What if the longer form fails? 🧪

Try `NhMm` first, then `Nh`, then `Mm`. Require the whole token.

Predict `1h`, `30m`, and `1h30`.

---
# What if the longer form fails?

## contd.

- `1h`: longer form fails, `Nh` succeeds → 60.
- `30m`: `Mm` succeeds → 30.
- `1h30`: missing final `m`; no form matches the whole token → invalid.

---
# Pair exercise: design list

```text
list [today | week | all] TAGS
```

The range is optional. Tags can repeat. Each present token must start after a separator.

---
# What should parse return? 🧪

Write a rule outline and exact results:

- `list`
- `list week #ti`
- `list #week`
- `list #ti week`

---
# What should parse return?

## contd.

| Input | Result |
|---|---|
| `list` | `{:command :list :tags []}` |
| `list week #ti` | `{:command :list :range :week :tags ["ti"]}` |
| `list #week` | `{:command :list :tags ["week"]}` |
| `list #ti week` | `nil` |

---
# A rule outline for list

Read the `list` keyword and check its boundary.

Then read **optional (separator + range)**, followed by **zero or more (separator + tag)**. Finally, allow trailing spaces and require end of input.

---
# An absent field and an empty collection

No range? Leave the `:range` key out of the result.

No tags on a `list` command? Include `:tags` with an empty list.

---
# How do the tags become one value?

Each tag rule can capture its name without the `#`.

Use `group` around the repeated tag pattern to collect the names into one capture. Zero tags then gives an empty collection.

---
# Can two tags touch? 🧪

Compare `list #ti #exam` with `list #ti#exam`.

Which part of your rule explains the difference?

---
# Can two tags touch?

## contd.

`list #ti #exam` gives tags `["ti" "exam"]`.

`list #ti#exam` fails: the first tag has no whole-word boundary and there is no separator between the two tags.

---
# Now you have a plan for list

Translate each part into a named Janet rule. Test one feature at a time: no arguments, range, one tag, multiple tags, and wrong order.

Keep the outline; the implementation is yours.

---
# Why titles need their own rules

```text
add Read about duet #music
add Meet at noon
```

For bare titles, the first whole word `due`, `at` or `for`, or a tag, ends the title.

---
# Where does each title stop? 🧪

For each line, give the title or explain why the full line fails.

```text
add Read about duet #music
add Meet at noon
```

---
# Where does each title stop?

## contd.

`Read about duet` is the first title. `duet` is a word, not the keyword `due`.

In the second line, `at` ends the title after `Meet`. The `add` command allows `at TIME` only inside a `due DATE` clause; `noon` is also not a valid `TIME` token.

---
# Quoting changes the title boundary

```text
add "Meet at noon"
add "Read \"Sipser\" ch. 1" #ti
```

The first title includes the word `at`. The second title contains the quote characters: `Read "Sipser" ch. 1`.

---
# What to check in a quoted title

The title must contain at least one character. Decode only `\"` and `\\`; reject other backslash escapes.

The closing quote needs a boundary. `add "glued"#ti` is invalid.

---
# Optionals still have an order

```text
add   TITLE TAGS [due DATE [at TIME]] [for DURATION]
start TITLE TAGS [at TIME]
stop  [at TIME]
```

For `add`, `at` depends on `due`, and `for` comes after the due clause if both are present. For `start`, `at` can appear on its own.

---
# Can the parser accept 31 February? 🧪

```text
add Pay rent due 2026-02-31
```

The assignment checks month `01`–`12` and day `01`–`31`. Does this line parse? Should the application schedule it?

---
# Can the parser accept 31 February?

## contd.

It parses under the assignment's rules. The date capture is `{:year 2026 :month 2 :day 31}`.

The application should reject the impossible date when it validates the command. Parsing the command does not execute it.

---
# Open the actual assignment

[Task 3: a command language with a PEG](https://github.com/pepe/culs-ti-git-practice/tree/main/assignments/automata-peg/peg)

- `README.md`: syntax and return values
- `command.janet`: grammar skeleton and `parse`
- `test.janet` and `ANSWERS.md`: self-check and reasoning

---
# Run the self-check

From `assignments/automata-peg`:

```sh
janet peg/test.janet
```

The untouched command skeleton contains a TODO error. Add working rules to see individual checks report successes and failures.

---
# Your first milestone

Get `done` and bare `stop` to return one dictionary each. Then add optional time to `stop` and try `list`.

After each step, test one valid line and one line that nearly matches.

---
# From input to instruction

`done 120` → `{:command :done :id 120}`

One grammar specifies what can be read and what result comes out.

[Janet PEG reference](https://janet-lang.org/docs/peg.html)

