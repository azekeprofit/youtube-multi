import { watch } from "fs";
import { bundle } from "./build";
import debounce from 'debounce'


function watcher() {
  watch("src", { recursive: true }, debounce((event, filename) => {
    console.log(`Reloaded: ${filename}`);
    bundle(false, undefined, false);
  }, 1000));
}

console.log(`Dev server started`);
bundle(false);
console.log(`Initial build done`);
watcher();
