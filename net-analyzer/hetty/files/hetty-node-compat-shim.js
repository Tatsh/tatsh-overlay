// Restore APIs that newer Node.js removed but Next.js 12's bundled
// dependencies still use. Loaded via NODE_OPTIONS=--require during the admin
// UI build only; it is never installed.
//
// Node >=24 removed buffer.SlowBuffer. Next 12 bundles jsonwebtoken, which
// pulls in buffer-equal-constant-time; that module dereferences
// SlowBuffer.prototype at load time and otherwise throws
// "Cannot read properties of undefined (reading 'prototype')".
const buffer = require('buffer');
if (buffer.SlowBuffer === undefined) {
  buffer.SlowBuffer = buffer.Buffer;
}
