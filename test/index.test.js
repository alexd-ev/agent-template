import assert from "node:assert/strict";
import test from "node:test";

import { greet } from "../index.js";

test("greets the world by default", () => {
  assert.equal(greet(), "Hello, World!");
});

test("greets a given name", () => {
  assert.equal(greet("CI"), "Hello, CI!");
});
