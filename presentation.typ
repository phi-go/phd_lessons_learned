#import "@preview/ctheorems:1.1.3": *
#import "@preview/numbly:0.1.0": numbly
#import "@preview/touying:0.6.1": *
#import "@preview/cetz:0.3.4"
#import "@preview/fletcher:0.5.7" as fletcher: node, edge
#import "@preview/muchpdf:0.1.1": muchpdf
#import fletcher.shapes: house, hexagon
#import themes.university: *
#import themes.metropolis: *

#set text(font: "Fira Sans")

#let diagram = touying-reducer.with(reduce: fletcher.diagram, cover: fletcher.hide)

// cetz and fletcher bindings for touying
#let cetz-canvas = touying-reducer.with(reduce: cetz.canvas, cover: cetz.draw.hide.with(bounds: true))
#let fletcher-diagram = touying-reducer.with(reduce: fletcher.diagram, cover: fletcher.hide)

// Overlay function for greyed-out images
#let overlay(img, color) = layout(bounds => {
  let size = measure(img, ..bounds)
  img
  place(top + left, block(width: size.width * 2, height: size.height * 2, fill: color))
})

// Function to create circled images
#let circled_image(img, width: 5cm, height: 5cm, radius: 2.5cm, stroke: 1pt, overlay-color: white.transparentize(80%)) = {
  box(
    clip: true,
    width: width,
    height: height,
    radius: radius,
    stroke: stroke,
    align(center + horizon,
      overlay(
        img,
        overlay-color
      )
    )
  )
}

// Image source tracking
#let image_sources = state("image_sources", ())

// Function to add image with source reference
#let sourced_image(img, source, ref-id: none, ann_pos: (alignment: bottom + right, dx: -1pt, dy: -1pt)) = context {
  let ann_pos = ann_pos
  let alignment = ann_pos.remove("alignment")
  let current_sources = image_sources.get()

  // Check if source already exists
  let existing_entry = current_sources.find(entry => entry.source == source)

  let id = if existing_entry != none {
    existing_entry.id
  } else if ref-id != none {
    ref-id
  } else {
    str(current_sources.len() + 1)
  }

  // Only add if source doesn't already exist
  if existing_entry == none {
    image_sources.update(sources => sources + ((id: id, source: source),))
  }

  box[
    #img
    #place(alignment, ..ann_pos,
      box(fill: white.transparentize(20%), stroke: 0.5pt, radius: 2pt, inset: 2pt)[
        #text(size: 8pt)[#id]
      ]
    )
  ]
}

// Function to display all image sources (for appendix)
#let display_image_sources() = context {
  let sources = image_sources.get()
  if sources.len() > 0 {
    for (i, entry) in sources.enumerate() {
      [#super[#entry.id] #entry.source]
      linebreak()
    }
  }
}

// Pdfpc configuration
// typst query --root . ./example.typ --field value --one "<pdfpc-file>" > ./example.pdfpc
#pdfpc.config(
  duration-minutes: 25,
  start-time: datetime(hour: 14, minute: 10, second: 0),
  end-time: datetime(hour: 14, minute: 35, second: 0),
  last-minutes: 5,
  note-font-size: 12,
  disable-markdown: false,
  default-transition: (
    type: "push",
    duration-seconds: 2,
    angle: ltr,
    alignment: "vertical",
    direction: "inward",
  ),
)

// Theorems configuration by ctheorems
#show: thmrules.with(qed-symbol: $square$)
#let theorem = thmbox("theorem", "Theorem", fill: rgb("#eeffee"))
#let corollary = thmplain(
  "corollary",
  "Corollary",
  base: "theorem",
  titlefmt: strong
)
#let definition = thmbox("definition", "Definition", inset: (x: 1.2em, top: 1em))
#let example = thmplain("example", "Example").with(numbering: none)
#let proof = thmproof("proof", "Proof")

#show: metropolis-theme.with(
  aspect-ratio: "16-9",
  // config-common(handout: true),
  // config-common(show-notes-on-second-screen: right),
  config-colors(
    secondary: rgb("#003860"),
  ),
  config-info(
    title: [PhD Lessons Learned],
    // subtitle: [Research Group Retreat],
    author: [Philipp Görz],
      // date: datetime.today().display(),
  ),
)

// #set heading(numbering: numbly("{1}.", default: "1.1"))

#title-slide()

== My PhD Journey

#slide[
  #v(2em)

  #grid(
    columns: (1fr, 1fr),
    column-gutter: 2em,
    [
      *Duration:*

      March 2019 --- August 2025

      #pause

      6 Years, 6 Months
    ],
    [
      *Dissertation based on:*

      - 1 top tier paper
      - 2 papers still under submission
      - 1 workshop
    ]
  )

  // let's dive into all the mistakes I made
]

== Outline

#slide[
  #align(center)[
  *Choosing a paper topic*

  #v(1cm)

  *Time Management & Planning*

  #v(1cm)

  *Writing & Publishing*

  #v(1cm)

  *Personal & Mental Health*
]

]

== Choosing a paper topic

#slide[
  #pdfpc.speaker-note(```md
    Personal notes:
    - Research is based on hype; past research tends to get forgotten - there's only so much in humanity's collective memory
    - Either create enough hype in your paper or work on something considered interesting
    - Learn the state of your research area: read papers, watch talks, read blogs
    - Talk with people
    - Sometimes it's clear if something will work (only need to implement); sometimes the problem is implementation
    - If unclear if something is possible (high risk), focus on prototyping the unclearest part
    - Either do something others cannot, take a long time to do, or something others don't want to do
    - Framework: known knowns, known unknowns, unknown unknowns

    TODO: Share how you personally choose your next paper topic
  ```)

  #pause

  - Science is not amassing an endless heap of knowledge, things get forgotten.

  #pause

  - *Filter*: Especially for Top Tier conferences the topic needs to be interesting *hype*.
    - Papers, talks, blogs, talk with people.

  #pause

  - *Options*: Do work on something requires resources, time, or knowledge. The fewer other people can replicate this the less likely there is no concurrent work.
    - Time 

  #pause

  - Think about a the paper storyline before commiting to a project. Play through possible outcomes of the experiments.

  #pause

  - Assess feasibility and risk: if it's clear something will work, just implement it; if uncertain, prototype the riskiest parts first (known unknowns vs. unknown unknowns)
]

== Working on a project

#slide[
  - Find someone that is willing to discuss project specifics (curse of knowledge)—That person is not Thorsten

  - Regular meetings even if progress is slow, just to ground yourself. Weekly review, planned / done.

  - Be honest with yourself. Not everything can work out.

  - Do not expect others to solve problems for you, they likely do not have the time or knowledge.
]

== Time Management & Planning

#slide[
  #pdfpc.speaker-note(```md
    Personal notes:
    - Aim for two projects: one main and one side (not counting 'helping out' projects)
    - Spend a little bit each day on the side project to stay in the groove—makes context switching cheaper
    - Don't let 'helping out' projects consume too much time; you cannot do everything
    - Do teaching/admin work strategically for connections, experience, and goodwill

    TODO: Share your strategies for juggling multiple projects
    "
  ```)

  #pause

  - You should have one main project and one side project. Have a Fallback.

  - Work on the side project a little bit every day. Reduces the cost of context switching, as the caches stay warm. (I suck at this.)

  - Set boundaries on "helping out" projects; you cannot do everything, and it's okay to say no.

  - Approach teaching and admin work strategically—do them for connections, experience, and goodwill, but don't let them dominate

  // *The reality:*
  //
  // #pause
  //
  // - You'll always have more than one project, and context switching is exhausting
  //
  // #pause
  //
  // - Aim for a sustainable structure: one main project and one side project (not counting collaborations where you're just helping out)
  //
  // #pause
  //
  // *What helped me:*
  //
  // #pause
  //
  // - Spend most time on your main project, but dedicate a little bit each day to your side project—staying "in the groove" makes context switching cheaper
  //
  // #pause
  //
  //
  // #pause
  //
  //
  // #pause
  //
  // - Keep clear priorities: what needs to happen this week?
]

= Writing & Publishing

== Paper Writing - Strategy

#slide[
  #pdfpc.speaker-note(```md
    Personal notes:
    - Storyline can guide you on what to work on next
    - Draft using bullet points, not complete sentences—easier to move around and restructure, helps overcome writer's block
    - You need more than a week to write a paper
    - You cannot complete writing if there are still open questions (waiting for remaining results you already know how they'll look is fine)
    - Good writing takes time and the more eyes the better; take the time to learn what good writing is

    TODO: Share your approach to writing papers
  ```)
  #pause

  - Draft using bullet points rather than complete sentences—easier to move around, restructure, and helps overcome writer's block

  #pause

  - Build a storyline first; it also guides what to work on, a draft is enough.

  #pause

  - You need your experiment results before you can really start writing. Though, a subset can already be enough.

  #pause

  - One week is not enough to write a paper. Only for a first draft.

  #pause

  - You need other people to read over your paper they will detect where things are unclear.

  #pause

  - Writing quality is crucial for the acceptance of a paper.
]

== Paper Writing - Target Audience

#slide[
  - Always write for your target audience, which is not yourself #pause and sadly not other people interested in this topic #pause, it's the reviewers.
    #pause
    - Reviewers will not read your paper closely, they do not have the time. *Repeat important points.*
    - Reviewers will have some initial preconception of what you are doing, which can be way off the mark. *Be very clear what and why you did things.*
    - Reviewers will look for reasons to throw your paper out. *Avoid giving them reasons.*
]

== Paper Writing - What I keep in mind
#slide[
  - Be concise and clear-this requires practice / experience.
  - Do not use "this", references make things unclear. Instead, repeat what you are talking about.
  - Paragraphs build up context with a payoff at the end.
  - Avoid forward references, except to stop reviewer brain (as in you know reviewers will ask for something but you really cannot change the storyline to address this earlier).
  - Do use contextual transitions. However, Furthermore, ...
]

== Dealing with Rejections & Reviews

#slide[
  #pdfpc.speaker-note(```md
    Personal notes:
    - Expect rejection; all you can do is write the paper—you cannot control reviewers

    TODO: Share how you handle rejection constructively
  ```)

  #pause

  *Everyone gets rejected:*

  #pause

  - Expect rejection as part of the process, be surprised by positive outcomes.

  #pause

  - All you can control is writing the best paper possible; you cannot control reviewers or their decisions

  #pause

  - Sometimes reviewers are right. Extract the useful feedback and ignore the rest.
]

= Personal & Mental Health

== Work-Life Balance

#slide[
  #pdfpc.speaker-note(```md
    Personal notes:
    - Marathon not a sprint
    - Do it for the experience, not just the degree
    - Exercise—sedentary life is problematic, mainly for mental health; find something you enjoy (it takes a while for your body to adapt)
    - Comparison is the thief of all joy; only compare yourself with your past self
    - Don't worry about work in your free time—this will only make relaxation worse

    TODO: Share how you managed work-life balance
  ```)

  #pause

  - It's ok to get stressed, however, you need to exercise to get rid of these chemicals.
    - Stress causes release of adrenalin and cortisol, body expects to fight or flight.
    - These released chemicals are used up during exercise. Adverse effects otherwise.
  - What exercise? The one you like and will actually do. Walking is already enough effort.

  #pause

  - Burnout is losing the expectation of reward for your effort.
    - Find small wins to get the sense of reward back. This is a positive feedback loop that will affect every aspect of your life.
    - You can work long hours on something but only if you truly believe it is worth it.
    - (You cannot trick yourself into believing something.)

  // #pause
  //
  // - You can't work 80 hours/week for 5 years—burnout is real
  //
  // #pause
  //
  // - Do it for the experience and growth, not just to get the degree
  //
  // #pause
  //
  // *What helped me:*
  //
  // #pause
  //
  // - Set boundaries: evenings and weekends off when possible, and don't worry about work during free time—worrying only ruins your relaxation
  //
  // #pause
  //
  // - Exercise regularly: a sedentary PhD life is problematic for mental health. Find something you enjoy, and give your body time to adapt
  //
  // #pause
  //
  // - Have hobbies and interests outside of research
  //
  // #pause
  //
  // - Don't compare yourself to others' highlight reels—comparison is the thief of all joy. Only compare yourself with your past self
]

= Summary

== Key Takeaways

#slide[
  #pause

  - *Choosing a paper topic:* Find something that is hype and easy for you to do.

  #pause

  - *Working on a project:* Do not work in isolation.

  #pause

  - *Time Management:* Focus on your projects.

  #pause

  - *Paper Writing*: Focus on storyline and good writing takes time.

  #pause

  - *Mental Health*: Exercise.

]

== 

#slide[
  #align(center + horizon)[
    #v(2em)
    #text(size: 32pt, weight: "bold")[Questions!]
    #v(1.5em)
    *PhD Lessons Learned*

    // #text(size: 16pt, weight: "bold")[Philipp Görz]
  ]
]

// #show: appendix
//
// = Appendix
//
// == Image Sources
//
// #slide[
//   #align(top)[
//     #text(size: 10pt)[
//       #display_image_sources()
//     ]
//   ]
// ]


// == When to Pivot vs. Persevere
//
// #slide[
//   #pdfpc.speaker-note(```md
//     TODO: Share a personal story about when you had to make the decision to pivot or persevere on a project
//   ```)
//   #pause
//
//   *Signs it might be time to pivot:*
//
//   #pause
//
//   - Can't find any papers that support your hypothesis
//
//   #pause
//
//   - Experiments consistently show nothing interesting
//
//   #pause
//
//   - Your advisor seems lukewarm about the direction
//
//   #pause
//
//   *When to keep going:*
//
//   #pause
//
//   - Initial negative results are actually interesting
//
//   #pause
//
//   - You're making slow but steady progress
// ]

// == Working with Collaborators & Advisors
//
// #slide[
//   #pdfpc.speaker-note(```md
//     Personal notes:
//     - Find at least one person to discuss specifics (not everyone can or wants to engage at that level)
//     - Regularly have meetings even if there is little progress, just to identify possible issues
//
//     TODO: Share your tips for effective collaboration
//   ```)
//
//   #pause
//
//   *Communication is key:*
//
//   #pause
//
//   - Find at least one person who can discuss project specifics with you—not every advisor or collaborator will fill this role, and that's okay
//
//   #pause
//
//   - Schedule regular check-ins even when there's minimal progress; these meetings help identify potential issues early
//
//   #pause
//
//   - Be honest about what's working and what isn't
//
//   #pause
//
//   - Ask for help before you're completely stuck
//
//   #pause
//
//   *Managing expectations:*
//
//   #pause
//
//   - Align on goals and timelines early
//
//   #pause
//
//   - Different collaborators have different working styles—learn to adapt and communicate accordingly
// ]

// == Setting Realistic Deadlines
//
// #slide[
//   #pdfpc.speaker-note(```md
//     TODO: Share how you estimate timelines and approach deadline setting
//   ```)
//
//   #pause
//
//   *Common pitfall:*
//
//   #pause
//
//   - "This should only take a week" → Takes a month
//
//   #pause
//
//   *Better approach:*
//
//   #pause
//
//   - Estimate how long you think it'll take
//
//   #pause
//
//   - Then multiply by 2 (or 3)
//
//   #pause
//
//   - Build in buffer time for when things go wrong
//
//   #pause
//
//   *Protip:* Things always go wrong
// ]

// == Common Pitfalls to Avoid
//
// #slide[
//   #pdfpc.speaker-note(```md
//     TODO: Share specific mistakes you made and what you learned from them
//   ```)
//
//   #pause
//
//   - Perfectionism paralysis
//
//   #pause
//
//   - Not documenting your experiments
//
//   #pause
//
//   - Spending too long on one approach without checking in
//
//   #pause
//
//   - Saying yes to everything
//
//   #pause
//
//   - Forgetting to take breaks
// ]


// == Publication Timeline Expectations
//
// #slide[
//   #pdfpc.speaker-note(```md
//     TODO: Share realistic timelines from your experience, from idea to publication
//   ```)
//
//   #pause
//
//   *From start to finish:*
//
//   #pause
//
//   - Idea → Experiments: 3-6 months
//
//   #pause
//
//   - First draft → Submission: 1-3 months
//
//   #pause
//
//   - Submission → Decision: 2-4 months
//
//   #pause
//
//   - Revisions (if needed): 1-2 months
//
//   #pause
//
//   *Total: ~9-15 months for one paper*
//
//   #pause
//
//   That's why you need multiple projects!
// ]
//

// == Dealing with Imposter Syndrome
//
// #slide[
//   #pdfpc.speaker-note(```md
//     TODO: Share your personal experience with imposter syndrome and how you dealt with it
//   ```)
//
//   #pause
//
//   *You're not alone:*
//
//   #pause
//
//   - Everyone feels this way sometimes
//
//   #pause
//
//   - Even successful researchers doubt themselves
//
//   #pause
//
//   *Reframe your thinking:*
//
//   #pause
//
//   - Focus on growth, not perfection
//
//   #pause
//
//   - Celebrate small wins
//
//   #pause
//
//   - Remember: you were admitted for a reason
// ]
//
// == Building Support Networks
//
// #slide[
//   #pdfpc.speaker-note(```md
//     TODO: Share the importance of community and how you built your support network
//   ```)
//
//   #pause
//
//   *Find your people:*
//
//   #pause
//
//   - Other PhD students who get it
//
//   #pause
//
//   - Mentors (formal and informal)
//
//   #pause
//
//   - Friends and family outside academia
//
//   #pause
//
//   *Don't isolate:*
//
//   #pause
//
//   - Share your struggles
//
//   #pause
//
//   - Celebrate successes together
//
//   #pause
//
//   - You don't have to do this alone
// ]
