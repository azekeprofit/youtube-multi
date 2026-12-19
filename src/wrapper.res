%%raw("import './style.css'")

let ytControlPanelId = `ytControlPanel`

let intervalId = ref(0)

intervalId := WebAPI.Window.setInterval2(
  WebAPI.DOM.window,
  ~handler=_ =>
    {
      let? Some(multiLangButton) = Preact.get(`button.ytp-subtitles-button.ytp-button`)

      let? Some(p) = Preact.get("#movie_player")
      let player = Youtube.Player(p)
      Captions.videoPlayer.value = Some(player)

      let? Some(
        ytSettingsMenu,
      ) = Preact.get(`.ytp-popup.ytp-settings-menu .ytp-panel .ytp-panel-menu`)

      Preact.render(
        <MultiLangButton player ytSettingsMenu />,
        switch Preact.get(`#${ytControlPanelId}`) {
        | Some(controlPanel) => controlPanel
        | None =>
          let controlPanel =
            WebAPI.DOM.window->WebAPI.Window.document->WebAPI.Document.createElement(`span`)
          multiLangButton->WebAPI.Element.before(controlPanel->WebAPI.Element.asNode)
          controlPanel.id = ytControlPanelId
          controlPanel
        },
      )
      WebAPI.Window.clearInterval(WebAPI.DOM.window, intervalId.contents)
      None
    }->ignore,
  ~timeout=200,
)

WebAPI.DOM.window
->WebAPI.Window.document
->WebAPI.Document.addEventListener(Custom(Types.youtubePotEvent), payload => Pots.addPot(payload))
