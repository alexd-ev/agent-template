import { pathToFileURL } from "node:url";

export function greet(name = "World") {
  return `Hello, ${name}!`;
}

const isMain =
  process.argv[1] !== undefined &&
  import.meta.url === pathToFileURL(process.argv[1]).href;

if (isMain) {
  console.log(greet(process.argv[2]));
}
