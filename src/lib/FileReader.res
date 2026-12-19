type fileReaderState = | @as("EMPTY") Empty | @as("LOADING") Loading | @as("DONE") Done

type t = {
  readyState: fileReaderState,
  mutable onload: {target: {result: string}} => unit,
  // error: WebAPI.Prelude.DOMException.t,
}

@new external make: unit => t = "FileReader"

@send external readAsText: (t, WebAPI.FileTypes.file, ~encoding: string=?) => unit = "readAsText"
