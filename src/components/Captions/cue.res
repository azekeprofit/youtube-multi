@jsx.component
let make = (~cue: VTTCue.t) => {
  let el = Signal.useSignalRef(None)
  Signal.useSignalEffect(_ => {
    let? Some(container) = el.current
    container->WebAPI.HTMLDivElement.replaceChildren(
      cue.getCueAsHTML()->WebAPI.DocumentFragment.asNode,
    )
    None
  })

  <div class="caption-visual-line">
    <div class="bg">
      <div class="ytp-caption-segment" ref={el->Signal.domRef} />
    </div>
  </div>
}
