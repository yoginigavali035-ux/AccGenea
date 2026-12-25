# Backend → Flutter mapping report

Source of truth: `Genealogy web1/server` (Express 4, Mongoose 8). Everything below was read from the code.
Paths in the "Flutter" columns are under `genealogy_application/lib`.

## 1. Authentication and permissions

| Topic | What the backend does |
|---|---|
| Session | JWT in an **httpOnly cookie named `token`**, valid 7 days. There is no `Authorization: Bearer` support and the token is never in a JSON body. |
| `requireAuth` | Reads the cookie. Missing, invalid or expired → `401 {message}`. |
| `requireApprovedMember` | Needs `treeId` and `membershipStatus == "approved"`, otherwise `403 {message}`. |
| Membership states | `none` → `pending` → `approved` (a rejected request goes back to `none`). There are no admin or user roles. |
| Edit a person | Only the user who created the record or the user who claimed it (`canEdit`). |
| Delete a person | If claimed: only the claimer. If not: only the creator. Never your own root profile (`canDelete`). |
| Review a join request | Only the request's `targetApproverUserId` sees it and can approve or reject it. |
| Logout | Clears the cookie only; the JWT itself is not revoked on the server. |

The Flutter client reads `token` from the `Set-Cookie` header, keeps it in secure storage (Keychain/Keystore) and sends it back as `Cookie: token=…`.

## 2. Endpoints

Access: **P** public, **A** signed in, **M** approved member.

| # | Method and path | Access | Input | Success response | Controller | Flutter repository | Screen |
|---|---|---|---|---|---|---|---|
| 1 | GET `/api/health` | P | – | 200 `{ok}` | inline in `app.js` | `SystemRepository.isHealthy` | Connection error |
| 2 | POST `/api/auth/register` | P | `email`*, `password`* (6+ characters) | 201 `{user}` + cookie | `register` | `AuthRepository.register` | (Legacy / local tests) |
| 2a | POST `/api/auth/otp/send` | P | `purpose`* (`register`), `email`*, `name` | 200 `{message, cooldownSeconds}` | – | `AuthRepository.sendOtp` | Sign in / Register |
| 2b | POST `/api/auth/otp/verify` | P | `purpose`* (`register`), `email`*, `otp`*, `name`*, `password`*, `state`, `region`, `district`, `taluka`, `nativeVillage` | 200/201 `{user}` + cookie | – | `AuthRepository.verifyRegisterOtp` | Sign in / Register |
| 3 | POST `/api/auth/login` | P | `email`*, `password`* | 200 `{user}` + cookie | `login` | `AuthRepository.login` | Sign in / Register |
| 4 | POST `/api/auth/logout` | P | – | 200 `{message}` | `logout` | `AuthRepository.logout` | Home menu, Onboarding |
| 5 | GET `/api/auth/me` | A | – | 200 `{user}` | `me` | `AuthRepository.me` | App start, "Check approval status" |
| 6 | POST `/api/people/match` | A | `name`*, `dateOfBirth`, `fatherName` | 200 `{matches[]}` | `matchPersonForOnboarding` | `PeopleRepository.match` | Onboarding |
| 7 | POST `/api/people/self` | A | `name`*, other person fields, `kul`, `gotra`, `district`, `taluka`, `nativeVillage` | 201 `{person, rootPersonId, treeId}` | `createSelfProfile` | `PeopleRepository.createSelf` | Onboarding |
| 8 | GET `/api/people/duplicates` | M | query `name` | 200 `{matches[]}` | `checkDuplicates` | `PeopleRepository.duplicates` | Add relative |
| 9 | GET `/api/people` | M | – | 200 `{people[]}` | `listPeople` | `PeopleRepository.list` | Add relative → existing person |
| 10 | POST `/api/people/relative` | M | `targetPersonId`*, `relation`*, `parentType`, then `existingPersonId` **or** `name`* + person fields | 201 (new) / 200 (linked) `{person, target, createdNew}` | `addRelative` | `PeopleRepository.addRelative` | Add relative |
| 11 | GET `/api/people/:id` | M | path `id` | 200 `{person}` | `getPerson` | `PeopleRepository.get` | Person details |
| 12 | PATCH `/api/people/:id` | M + `canEdit` | any person fields; `null` clears a date | 200 `{person}` | `updatePerson` | `PeopleRepository.update` | Edit person |
| 13 | DELETE `/api/people/:id` | M + `canDelete` | path `id` | 200 `{message}` | `deletePerson` | `PeopleRepository.delete` | Person details |
| 14 | GET `/api/tree/locations` | P | – | 200 `{locations}` | `getLocations` | `TreeRepository.locations` | Location selector |
| 14a | GET `/api/locations/suggest` | P | `level`* (`state`/`region`/`district`/`taluka`/`village`), `q`, `state`, `region`, `district`, `taluka` | 200 `{suggestions[], similar[]}` | – | `TreeRepository.suggestLocations` | Create account → Origin Location |
| 15 | GET `/api/tree/search` | A | query `district`*, `taluka`*, `village`, `kul`, `gotra` | 200 `{matches[], nearbyMatches[]}` | `searchTreesByLocation` | `TreeRepository.search` | Onboarding → village search |
| 16 | GET `/api/tree` | M | – | 200 `{treeId, rootPersonId, tree, people[]}` | `getTree` | `TreeRepository.getTree` | Home (Tree, Vanshavali, List) |
| 17 | PATCH `/api/tree/details` | M | `name`, `kul`, `gotra`, `district`, `taluka`, `nativeVillage` | 200 `{tree}` | `updateTreeDetails` | `TreeRepository.updateDetails` | Edit family details |
| 18 | POST `/api/join-requests` | A | `personId` **or** `treeId` + `requesterName`*, `requesterGender`, `requesterDob`, `requesterBirthplace` | 201 (new) / 200 (already pending) `{joinRequest, membershipStatus}` | `createJoinRequest` | `JoinRequestRepository.create…` | Onboarding |
| 19 | GET `/api/join-requests` | M | – | 200 `{requests[]}` | `listPendingJoinRequests` | `JoinRequestRepository.listPending` | Join requests |
| 20 | POST `/api/join-requests/:id/approve` | M + approver | path `id` | 200 `{message}` | `approveJoinRequest` | `JoinRequestRepository.approve` | Join requests |
| 21 | POST `/api/join-requests/:id/reject` | M + approver | path `id` | 200 `{message}` | `rejectJoinRequest` | `JoinRequestRepository.reject` | Join requests |
| 22 | GET `/api/people/:id/photo` | M | path `id` | 200 image bytes | `getPersonPhoto` | `ApiClient.getBytes` through `PhotoCache` | Every member picture, PDF |
| 23 | POST `/api/people/:id/photo` | M + `canEdit` | multipart field `photo`: JPEG, PNG or WebP, up to 5 MB | 200 `{person}` | `uploadPersonPhoto` | `PeopleRepository.uploadPhoto` | Member details, Edit person, Add relative |
| 24 | DELETE `/api/people/:id/photo` | M + `canEdit` | path `id` | 200 `{person}` | `deletePersonPhoto` | `PeopleRepository.deletePhoto` | Member details, Edit person |

\* required. Person fields: `name, gender, dateOfBirth, birthplace, marriageDate, deathDate, currentPlace, contactNumber, currentAddress, notes, maidenName, parentsVillage`.

### Not reachable

`routes/inviteRoutes.js` defines `GET /:token` and `POST /`, but `app.js` never mounts it. Every `/api/invites` call returns `404 Route not found.` There is also no code that redeems an invite, and the website does not use it. It is therefore not integrated in Flutter.

### Errors

Always `{message}`. `400` validation or bad id, `401` session, `403` permission, `404` not found, `409` conflict, `500` server.

## 3. Database models

| Mongoose model | Main fields | References | Dart model |
|---|---|---|---|
| `User` | `email` (unique), `passwordHash` (never returned), `membershipStatus` | `treeId` → Tree, `rootPersonId` → Person | `AuthUser` |
| `Tree` | `name`, `kul`, `gotra`, `district`, `taluka`, `nativeVillage` | `createdBy` → User | `TreeDetails`, `TreeSearchSummary` |
| `Person` | person fields above, `normalizedName` | `treeId` → Tree, `createdByUserId` / `claimedByUserId` → User, `parents[].person` → Person with `type`, `spouses[]` → Person | `Person`, `ParentLink`, `DuplicateMatch`, `OnboardingMatch` |
| `JoinRequest` | `requesterName/Gender/Dob/Birthplace`, `status`, `reviewedAt` | `treeId`, `personId`, `requesterUserId`, `targetApproverUserId`, `reviewedBy` | `JoinRequestItem`, `CreatedJoinRequest` |
| `TreeInvite` | `token`, `expiresAt`, `usedAt` | `treeId`, `personId`, `createdBy`, `usedBy` | none (route not mounted) |

Only `parents` and `spouses` are stored. Siblings and children are derived from them. `level`, `generation`, `relationToUser` and `isSelf` are calculated by the server and only returned by `GET /api/tree`.

Enums: gender `male | female | other | ""`, parent type `biological | adoptive | step`, relation `father | mother | spouse | child | brother | sister`.

Dates: person dates are `YYYY-MM-DD` or `null`; `createdAt` / `updatedAt` are ISO-8601 UTC.

## 4. Features the backend does not have

- **Pagination**: list endpoints return everything.
- **Server-side people search or filter**: only exact-name duplicates and the village search exist. The website filters the loaded tree by text and generation on the client, and Flutter does the same.
- **Password reset, change of email, account deletion.**

## 5. Response details handled in the client

- `POST /api/join-requests` returns `{id, treeId, personId, status}` when it creates a request, but the raw database document (`_id`, …) when the same request is already pending. `CreatedJoinRequest` accepts both.
- Adding a spouse also links that spouse as a biological parent of existing children where allowed, so the tree is reloaded after every change.
- Approving a "join tree" request creates a person with no links. They have `level` and `generation` `null` and appear under "Unlinked".
