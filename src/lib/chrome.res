type webRequestType = {
  onBeforeRequest: {
    @meth addListener: ({tabId: string, url: string} => unit, {urls: array<string>}) => unit,
  },
}

@val external webRequest: webRequestType = "chrome.webRequest"

type scriptingType<'arg> = {
  @meth
  executeScript: {
    target: {tabId: string},
    func: 'arg => unit,
    args: array<'arg>, // using an array here because args describes several parameters, but in func handler we will be only using first argument
  } => unit,
}

@val external scripting: scriptingType<'arg> = "chrome.scripting"
