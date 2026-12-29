# GeoGoal Academy Product Design

## Name

**GeoGoal Academy**

The name is original and combines:

- Geography practice
- Game-like goal progress
- A clear educational purpose

## Audience

Primary:

- Elementary students approximately ages 6–11
- Children learning flags, capitals, continents, and landmarks

Secondary:

- Parents
- Teachers
- Schools and libraries

## Visual design

- Primary blue: trusted, classroom-friendly, and high contrast
- Green: success and positive feedback
- Yellow: active prompts and goal moments
- White cards: readable mobile layout
- Rounded controls: finger-friendly and approachable
- Minimal stadium references: geography is the focus

Avoid:

- Gambling-like progress
- Rapid flashing or reward loops
- Aggressive purchase prompts
- Dense desktop grids on mobile
- Red-only error feedback

## Core loop

1. Child chooses a learning mode.
2. The game presents one clear prompt.
3. The child selects one of four answers.
4. The correct answer is briefly highlighted.
5. A streak and score update.
6. A short 2-minute round ends with a celebratory result.
7. The child can repeat or choose another mode.

## Learning modes

### Flag Sprint

- Prompt: identify the country matching a flag
- Free at launch
- Includes only verified, readable flag representations

### Capital Quest

- Prompt: identify a country's capital
- Free at launch
- Include the full country name next to the prompt

### Continent Sort

- Prompt: identify the continent or world region
- Free at launch
- Handle regions consistently; for example, classify by classroom convention

### Landmark Hunt

- Prompt: identify the country containing a landmark
- Free at launch
- Prefer landmarks already familiar to elementary students

## Difficulty progression

Each mode should eventually support:

- Practice: no timer, immediate answer explanation
- Match: 2-minute beginner round
- Explorer: 5-minute mixed round
- Challenge: 10-minute or all-content round

The first implementation should use timer choices only after the core loop has
been test-driven. Difficulty must come from content and prompts, not paid
advantages.

## Feedback

Correct answer:

- Green highlight
- Positive short sound
- Streak increment
- Non-blocking success text

Incorrect answer:

- Highlight the chosen answer and correct answer
- Short neutral sound
- Reset the streak
- Explain only the answer, not the child's ability

Avoid language such as “wrong,” “failure,” or repeated warnings. Prefer
“Almost!” or “Good try!”

## Accessibility

Required:

- 44-pixel minimum touch targets
- Keyboard support
- Visible focus
- Reduced-motion support
- `prefers-reduced-motion` handling
- Screen-reader labels for controls and results
- No answer conveyed only by color
- No answer conveyed only by sound

## Ads and purchases

The default launch has no advertising and no required purchase. If a supporter
edition is approved later, it must be available through an adult-facing page
and never interrupt a timed question.

## Analytics

Do not collect personal or cross-platform analytics by default. An approved
aggregate view may track only:

- Mode selected
- Round start and completion
- Correct and incorrect answer totals
- Crash or technical failures

It must not capture player identity, location, school, or chat.
