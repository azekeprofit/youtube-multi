@jsx.component
let make = (~label, ~captionId, ~title) => {
  let checked = Signal.useComputed(_ => captionId->Store.getShowCap)
  Signal.useSignalEffect(_ => {
    let? Some(track) = Store.trackContainer.value->Dict.get(captionId->Types.asKey)
    track.mode = checked.value ? Showing : Hidden
    Some(_ => track.mode = Disabled)
  })

  <label titleAsSignal={title}>
    <input
      type_="checkbox"
      checkedAsSignal={checked->Signalish.fromSignal}
      onInputEvent={e =>
        captionId->Store.setShowCap(
          e.currentTarget.checked ? Date(Date.make()->Date.toString) : None,
        )}
    />
    {label->Signalish.string}
  </label>
}
