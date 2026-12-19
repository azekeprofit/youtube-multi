let pop = (iter, fun) =>
  switch iter->IteratorObject.next {
  | Yield({value: Some(s)}) => fun(s)
  | _ => None
  }

let str = i => pop(i, n => Some(n))
let float = i => pop(i, Float.fromString)
let int = i => pop(i, Int.fromString)

let time = i => {
  let? Some(hour) = float(i)
  let? Some(minute) = float(i)
  let? Some(second) = float(i)
  let? Some(ms) = float(i)

  Some(hour * 60.0 * 60.0 + minute * 60.0 + second + ms / 1000.0)
}

let loadSrtLine = (track, capId, srtLines) => {
  let lineRegex = /(\d+)\r?\n(\d\d):(\d\d):(\d\d)\,(\d\d\d) --> (\d\d):(\d\d):(\d\d)\,(\d\d\d)\r?\n/
  let i = srtLines->String.splitByRegExp(lineRegex)->Array.values->IteratorObject.drop(1)

  // @tailcall // see: https://github.com/rescript-lang/rescript/pull/9592/
  let rec cue = _ => {
    let? Some(index) = int(i)
    let? Some(start) = time(i)
    let? Some(end) = time(i)
    let? Some(text) = str(i)
    Captions.addCue(track, capId, start, end, text, index)
    cue()
  }

  cue()->ignore
}

let createTrack = (fileName, lines) =>
  {
    let capId = Types.CaptionId(`srtFile.${fileName}`)
    let? Some(track) = Store.addTrack(capId, fileName)
    loadSrtLine(track, capId, lines)
    Store.setShowCap(capId, Boolean(true))
    Store.addSrtCaption(capId, fileName)
    None
  }->ignore

let loadSrtCaptions = (srtFilesObj: WebAPI.FileTypes.file) => {
  let fileReader = FileReader.make()
  fileReader.onload = e => createTrack(srtFilesObj.name, e.target.result)
  fileReader->FileReader.readAsText(srtFilesObj, ~encoding="UTF-8")
}
