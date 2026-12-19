type signalMethods<'t> = {
  @meth subscribe: ('t => unit) => unit,
  @meth peek: unit => 't,
}

type t<'t> = {
  mutable value: 't,
  ...signalMethods<'t>,
}

type ref<'t> = {
  mutable current: 't,
  ...signalMethods<'t>,
}

@module("@preact/signals")
external useSignalEffect: (unit => Types.cleanup) => unit = "useSignalEffect"

@module("@preact/signals")
external useSignal: 'a => t<'a> = "useSignal"

@module("@preact/signals/utils")
external useSignalRef: 'a => ref<'a> = "useSignalRef"

@module("@preact/signals")
external make: 'a => t<'a> = "signal"

@module("@preact/signals")
external computed: (unit => 'a) => t<'a> = "computed"

@module("@preact/signals")
external effect: (unit => Types.cleanup) => unit = "effect"

external float: t<float> => Jsx.element = "%identity"
external int: t<int> => Jsx.element = "%identity"
external string: t<string> => Jsx.element = "%identity"

@module("@preact/signals")
external useComputed: (unit => 't) => t<'t> = "useComputed"

type showProps = {@as("when") when_: t<bool>, fallback?: Jsx.element, children?: Jsx.element}

@module("@preact/signals/utils")
external show: Component.component<showProps> = "Show"

let show = show

type forProps<'val> = {
  each: t<array<'val>>,
  fallback?: Jsx.element,
  getKey?: 'val => string,
  children: ('val, int) => Jsx.element,
}

@module("@preact/signals/utils")
external for_: Component.component<forProps<'val>> = "For"

let for_ = for_

/// Prevent Rescript optimising away signal values as dead code, because we need signal.value evaluating
//  for its tracking effect even if value itself isn't used
external track: 'v => unit = "%identity"
let track: t<'v> => unit = signal => signal.value->track
