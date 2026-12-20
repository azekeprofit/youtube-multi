@jsx.component
let make = _ =>
  <span class="ytp-menuitem" ariaHasPopup="true" role="menuitem" tabIndex={0}>
    <div class="ytp-menuitem-icon">{`CC`->Preact.string}</div>
    <div class="ytp-menuitem-label">{`Load .srt`->Preact.string}</div>
    <div class="ytp-menuitem-content">
      <div>
        <input
          type_="file"
          accept=".srt"
          multiple={false}
          onInputEvent={e =>
            switch e.currentTarget.files {
            | [file] => file->SrtSubtitle.loadSrtCaptions
            | _ => ()
            }}
        />
      </div>
    </div>
  </span>
