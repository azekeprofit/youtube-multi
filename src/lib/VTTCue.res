type t = {
  text: string,
  ...WebAPI.WebVttTypes.textTrackCue,
}

@new external make: (float, float, string) => t = "VTTCue"
external asTrack: t => WebAPI.WebVttTypes.textTrackCue = "%identity"

@get external cueListLength: WebAPI.WebVttTypes.textTrackCueList => int = "length"
external cueListToArray: WebAPI.WebVttTypes.textTrackCueList => array<t> = "Array.from"
