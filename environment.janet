(import twm/thicket :prefix "" :export true)
(import twm/navigation
        :only [=>symbiont/initial-state]
        :prefix "" :export true)
(import jhydro :as hydro)

(def ctx "Jhydro context" "prsnstar")

(def datastar
  "Where Datastar is loaded from. One version for every place of the thicket."
  "https://cdn.jsdelivr.net/gh/starfederation/datastar@1.0.0-RC.7/bundles/datastar.js")

# HTTP
(def stylesheets
  ```
  The stylesheets a page links, in this order: daisyUI's parts, its two
  themes, Present Star's own page, and the slides with the presenter and
  the watcher laid out around them.

  All are served from `public/`, from the root. The order is the order of
  their cascade layers -- base, then daisyUI's utilities, then
  `present-star` -- which is what lets the last two have the final word
  without one `!important`.
  ```
  ["/daisyui/daisyui-5.7.50.css" "/daisyui/themes-5.7.50.css"
   "/present-star.css" "/slides.css"])

(defn <page/head/>
  "HTML page head"
  [title]
  [:head
   [:title title " · Present Star"]
   [:meta {:charset "utf-8"}]
   [:meta {:name "viewport" :content "width=device-width, initial-scale=1"}]
   ;(seq [href :in stylesheets] [:link {:rel "stylesheet" :href href}])])

(defn <page/header/>
  ```
  HTML page header, with the logout control when `lgt` is set.

  A topbar rather than daisyUI's navbar: the header is Present Star's own
  layout, and a class of daisyUI's name would bring its rules along.
  ```
  [title &opt lgt]
  [:header {:class "topbar"}
   [:span {:class "brand"} "Present Star"]
   [:span {:class "title"} title]
   # Asked over Datastar, never navigated to: `/logout` answers with a
   # stream of the transition, and a document sent there as a document
   # renders the events as text and then has nowhere to go.
   (if lgt [:button {:class "btn btn-ghost btn-sm"
                     :data-on:click (ds/get "/logout")} "Log out"])])

(defn <page/>
  ```
  The document every place of this thicket serves, with `main` inside it.

  The sentry standing in the presenter's door renders this very shell, so
  the door looks like the place behind it and only what is streamed into
  `#stage` tells them apart.
  ```
  [title main &opt lgt class]
  (hg/html
    @[hg/doctype-html
      [:html {:lang "en"}
       (<page/head/> title)
       [:body (if class {:class class} {})
        (<page/header/> title lgt)
        main
        [:script {:type "module" :src datastar}]]]]))

(defn page/app
  "Middleware wrapping a handler's `[title content lgt class]` in the page."
  [next-middleware]
  (fn :page/app [req]
    (if-let [resp (next-middleware req)
             [title content lgt class] resp]
      # The same stage the door raises. A transition is written for
      # `#stage` whichever side of the handover asks for it.
      (membrane/resp (<page/> title [:main {:id "stage"} content] lgt class))
      (http/not-found))))

(defn <moving/>
  "What a stage says while a place is changing hands."
  [verb whither place]
  @[[:h1 verb]
    [:h2 ;(if (present? whither) [whither " "] [])
     (if place (. "the " (human place)) "the entrance")
     (hg/raw "&hellip;")]])

(defn transition/navigating
  ```
  The way into the presenter: say where we are going, then go.

  The secret goes with the gate. A signal outlives the element that
  declared it, and Datastar sends every signal it holds with every request
  it makes afterwards -- so the form is emptied rather than merely taken
  away, or the password would ride along in the next URL.
  ```
  [address &opt place]
  (string
    (ds/msg/patch-signals {:secret ""})
    (ds/msg/remove-elements "#gate")
    (ds/msg/patch-elements (hg/html (<moving/> "Moving" "to" place)) "#stage" "inner")
    (ds/msg/patch-elements
      (hg/html (<script/redirect/> address)) "body" "append")))

(defn transition/leaving
  "The way out of the presenter: the same navigation, said the other way round."
  [address &opt place]
  (string
    (ds/msg/remove-elements "#gate")
    (ds/msg/patch-elements (hg/html (<moving/> "Leaving" "" place)) "#stage" "inner")
    (ds/msg/patch-elements
      (hg/html (<script/redirect/> address)) "body" "append")))

# Slides
(defn slide/at
  "The `n`th slide of `deck`, or nil."
  [deck n]
  (if (and deck n (>= n 0)) (get-in deck [:slides n])))

(defn section/at
  "The section of `deck` its `n`th slide belongs to, or nil."
  [deck n]
  (if (and deck n)
    (find |(and (>= n ($ :first)) (< n (+ ($ :first) ($ :count))))
          (get deck :sections []))))

(defn <deck/line/>
  ```
  What, which part, who and when, as one line. A section called what its
  deck is called is not said twice.
  ```
  [{:title title :section section :author author :date date}]
  (def part (if (not= (string/ascii-lower (or section ""))
                      (string/ascii-lower (or title "")))
              section))
  [:span {:class "deck-line"}
   (string/join (filter present? [title part author date]) " · ")])

(defn line/at
  ```
  What the foot of the `n`th slide of `deck` says: its deck, section,
  author and date, and its number, a section's own author and date over
  the deck's. Nil for the deck's first slide, which says it all already.

  A recording numbers its slides as the deck it was recorded from did, so
  its first slide is that deck's first, not the first one shown.
  ```
  [deck n]
  (def shown (if-let [at (get-in deck [:recorded :at])] (get at n) n))
  (when (and shown (pos? shown))
    (def part (or (section/at deck n) {}))
    {:title (deck :title)
     :section (part :title)
     :author (get part :author (deck :author))
     :date (get part :date (deck :date))
     :slide shown
     :count (get-in deck [:recorded :count] (length (get deck :slides [])))}))

(defn <slide/>
  ```
  One slide as it is shown: the deck's section in a frame that keeps the
  proportions of a projector, whatever the window. Given its `line`, the
  frame carries at its foot what lecture this is, so it goes to the wall
  with the slide.
  ```
  [section &opt class line]
  [:div {:class (if class (. "slide " class) "slide")}
   (or section [:section])
   ;(if line
      [[:footer {:class "foot"}
        (<deck/line/> line)
        [:span (inc (line :slide)) " / " (line :count)]]]
      [])])

# Events
(defn refresh/following
  ```
  RPC function refreshing, of everything the tree pushes, only what
  `followed` names.

  A symbiont's world is what it follows. The tree tells every registered
  peer about every change, and whoever needs only the live slide must not
  go and fetch the whole of every deck because a deck changed -- the
  watcher would then be holding slides nobody has been shown yet.
  ```
  [followed]
  (fnr :refresh [produce-resp ok-resp]
       (def [what] args)
       (if (index-of what followed) [(^tree/refresh-view what)] [])))

(defn ^start
  ```
  Starts a symbiont's machinery: its view, its RPC, its registration with
  the tree, and its first projection of `colls`.

  Readiness comes last, after the session capability and the projection
  are both installed. A browser handed over to the presenter waits for
  exactly this, and one let through earlier would meet a door that did not
  yet know its session.
  ```
  [prepare colls]
  (make-watch
    [prepare
     (^rpc/start
       [(^tree/register :tree false
                        (projection/^refresh colls
                                             (projection/^ready)
                                             AetherReady))])]
    "start"))

# Relays
(def relay/psk
  ```
  The shared key of every relay's handshake. It is no secret, and meant to
  be none: whom a relay admits, and which relay a recorder talks to, the
  public keys decide.
  ```
  "present-star relays: keys decide")

(def relay/wait
  "Seconds a relay holds a follower's ask before answering it as it stands."
  20)

(defn key/bin
  "The key written in `hex`, as jhydro takes it."
  [hex]
  (string (hydro/util/hex2bin hex)))

(defn identity/keypair
  ```
  The keypair of a thicket's `identity`, `{:public :secret}` in hex, as
  jhydro takes it. A thicket is known to others by its public key: its
  relay admits followers by theirs, and its recorder follows relays by
  theirs.
  ```
  [{:public public :secret secret}]
  {:public-key (key/bin public) :secret-key (key/bin secret)})

# Utils
(setdyn :ctx ctx)
