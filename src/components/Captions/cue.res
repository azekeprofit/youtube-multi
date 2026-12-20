@jsx.component
let make = (~cue: VTTCue.t) => {
  let el = Preact.useRef(None)
  Preact.useEffect(_ => {
    let? Some(container) = el.current
    container->WebAPI.HTMLDivElement.replaceChildren(
      cue.getCueAsHTML()->WebAPI.DocumentFragment.asNode,
    )
    None
  }, [cue.text])

  <div class="caption-visual-line">
    <div class="bg">
      <div class="ytp-caption-segment" ref={el->Preact.domRef} />
    </div>
  </div>
}
