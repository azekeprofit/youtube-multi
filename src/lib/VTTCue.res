type t = {
  text: string,
  @meth getCueAsHTML: unit => WebAPI.DOMTree.documentFragment,
  ...WebAPI.WebVttTypes.textTrackCue,
}

@new external make: (float, float, string) => t = "VTTCue"
external asTrack: t => WebAPI.WebVttTypes.textTrackCue = "%identity"
external asArrayLike: WebAPI.WebVttTypes.textTrackCueList => Array.arrayLike<t> = "%identity"
