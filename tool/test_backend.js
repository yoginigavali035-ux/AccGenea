// Runs the existing backend code, unmodified, on an empty in-memory MongoDB so
// the Flutter tests never touch the real database. Nothing is written to the
// server folder.
//
//   node tool/test_backend.js "C:/Genealogy web1/server" [port]
const fs = require('fs');
const os = require('os');
const path = require('path');
const { createRequire } = require('module');

const serverDir = path.resolve(process.argv[2] || '');
const port = Number(process.argv[3] || 5055);
const load = createRequire(path.join(serverDir, 'app.js'));

process.env.JWT_SECRET = 'flutter-integration-tests-only';
process.env.NODE_ENV = 'test';
process.env.UPLOAD_DIR = fs.mkdtempSync(path.join(os.tmpdir(), 'genealogy-flutter-uploads-'));

async function main() {
  process.chdir(serverDir); // Finds the MongoDB binary already cached there.
  const { MongoMemoryServer } = load('mongodb-memory-server');
  const mongo = await MongoMemoryServer.create();
  await load('mongoose').connect(mongo.getUri());
  load('./app').listen(port, () => {
    console.log(`Test backend on http://localhost:${port}`);
    console.log(`MongoDB ${mongo.getUri()}`);
  });
}

main().catch((err) => {
  console.error(err);
  process.exit(1);
});
