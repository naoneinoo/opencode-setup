// Termux/Android: playwright-core refuses to start because process.platform is
// "android". Report "linux" so its registry logic runs, then hand over to the
// real MCP CLI unchanged.
Object.defineProperty(process, 'platform', { value: 'linux', configurable: true });

const cli = '/data/data/com.termux/files/usr/lib/node_modules/@playwright/mcp/cli.js';
process.argv = [process.argv[0], cli, ...process.argv.slice(2)];
require(cli);
