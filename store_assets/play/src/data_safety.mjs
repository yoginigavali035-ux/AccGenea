// Fills Play Console's data safety export for AccGenea.
//   node store_assets/play/src/data_safety.mjs <export.csv> <import.csv>
import fs from 'node:fs';
const [, , src, dst] = process.argv;
const ACCOUNT = ['PSL_APP_FUNCTIONALITY', 'PSL_ACCOUNT_MANAGEMENT'], APP = ['PSL_APP_FUNCTIONALITY'];
// type: [group, required?, purposes]
const TYPES = {
  PSL_NAME: ['PERSONAL', true, ACCOUNT],
  // Sign-up needs an email address or a WhatsApp number, so neither is required.
  PSL_EMAIL: ['PERSONAL', false, ACCOUNT],
  PSL_USER_ACCOUNT: ['PERSONAL', true, ACCOUNT],
  PSL_ADDRESS: ['PERSONAL', false, ACCOUNT],
  PSL_PHONE: ['PERSONAL', false, ACCOUNT],
  PSL_OTHER_PERSONAL: ['PERSONAL', false, APP],
  PSL_PHOTOS: ['PHOTOS_AND_VIDEOS', false, APP],
  PSL_USER_GENERATED_CONTENT: ['APP_ACTIVITY', false, APP],
};
const want = new Map([
  ['PSL_DATA_COLLECTION_COLLECTS_PERSONAL_DATA,', 'true'],
  ['PSL_DATA_COLLECTION_ENCRYPTED_IN_TRANSIT,', 'true'],
  ['PSL_SUPPORTED_ACCOUNT_CREATION_METHODS,PSL_ACM_USER_ID_PASSWORD_OTHER_AUTH', 'true'],
  ['PSL_ACCOUNT_DELETION_URL,', 'https://genealogy.acczite.com/account-delete'],
  ['PSL_SUPPORT_DATA_DELETION_BY_USER,DATA_DELETION_YES', 'true'],
  ['PSL_DATA_DELETION_URL,', 'https://genealogy.acczite.com/data-delete'],
]);
for (const [t, [group, required, purposes]] of Object.entries(TYPES)) {
  const q = `PSL_DATA_USAGE_RESPONSES:${t}:`;
  want.set(`PSL_DATA_TYPES_${group},${t}`, 'true');
  want.set(`${q}PSL_DATA_USAGE_COLLECTION_AND_SHARING,PSL_DATA_USAGE_ONLY_COLLECTED`, 'true');
  want.set(`${q}PSL_DATA_USAGE_EPHEMERAL,`, 'false');
  want.set(`${q}DATA_USAGE_USER_CONTROL,PSL_DATA_USAGE_USER_CONTROL_${required ? 'REQUIRED' : 'OPTIONAL'}`, 'true');
  for (const p of purposes) want.set(`${q}DATA_USAGE_COLLECTION_PURPOSE,${p}`, 'true');
}
const left = new Set(want.keys());
const text = fs.readFileSync(src, 'utf8').replace(/^([^,\r\n]*),([^,\r\n]*),([^,\r\n]*),/gm, (line, q, r) => {
  const key = `${q},${r}`;
  if (!want.has(key)) return line;
  left.delete(key);
  return `${key},${want.get(key)},`;
});
if (left.size) throw new Error(`Not in the export: ${[...left].join(' | ')}`);
fs.writeFileSync(dst, text);
console.log(`${want.size} answers written`);
