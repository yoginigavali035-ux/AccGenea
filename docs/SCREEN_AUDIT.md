# Screen audit

What each Flutter screen calls on the existing backend, and where the matching
website feature lives. Endpoint details are in [API_MAPPING.md](API_MAPPING.md).

| Flutter screen | Actions | Endpoints | Website reference |
|---|---|---|---|
| Sign in / Register (`auth_screen`) | Sign in, create account with 6-digit email OTP & 5-level Origin Location, form validation | `POST /auth/login`, `POST /auth/otp/send`, `POST /auth/otp/verify`, `GET /locations/suggest` | `app/login`, `app/register` |
| Onboarding (`onboarding_screen`) | Find my record, claim it, search by village, request to join, start a new tree | `POST /people/match`, `POST /join-requests`, `GET /tree/search`, `GET /tree/locations`, `POST /people/self` | `app/onboarding` |
| Waiting for approval (`onboarding_screen`) | Check status, sign out | `GET /auth/me`, `POST /auth/logout` | `app/onboarding` |
| Home: Tree (`mobile_tree_view`; wide screens: `tree_view`) | Generation filter, open a member, add relative, pull to refresh | `GET /tree` | `TreeView`, `LevelFilter` |
| Home: Vanshavali (`vanshavali_view`) | Expand generations, open a member, edit family details, print / save PDF | `GET /tree` | `VanshavaliView` |
| Home: List (`people_list_view`) | Search, filter by generation, gender and relationship, open a member, pull to refresh | `GET /tree` | `FamilyListView`, "Jump to person" |
| Home menu | My profile, refresh, edit family details, sign out | `GET /people/:id`, `GET /tree`, `POST /auth/logout` | `app/tree` header |
| Member details (`member_details_sheet`) | View, quick add, open relatives, upload/change/remove photo, delete | `GET /people/:id`, `POST /people/:id/photo`, `DELETE /people/:id/photo`, `DELETE /people/:id` | `PersonDrawer` |
| Edit person (`edit_person_screen`) | Save, upload/change/remove photo | `PATCH /people/:id`, `POST /people/:id/photo`, `DELETE /people/:id/photo` | `PersonDrawer` |
| Add relative (`add_relative_sheet`) | Duplicate check, add new, link existing, optional photo upload | `GET /people/duplicates`, `POST /people/relative`, `POST /people/:id/photo`, `GET /people` | `AddRelativeModal`, `DuplicateModal` |
| Family details (`edit_tree_screen`) | Save | `PATCH /tree/details`, `GET /tree/locations` | `VanshavaliView` |
| Join requests (`join_requests_screen`) | Approve, reject | `GET /join-requests`, `POST /join-requests/:id/approve`, `POST /join-requests/:id/reject` | `app/tree` requests dialog |
| Splash (`splash_screen`) | Shows the logo while the saved session is checked | `GET /auth/me` | – |
| About (`about_screen`, from the account menu) | Shows the logo, name and tagline | – | – |
| Connection error (`connection_error_screen`) | Try again | `GET /health`, `GET /auth/me` | – |

All paths start with `/api`.

## Requested modules without a backend

These have no route, model or controller on the server and no page on the
website, so the app does not show them: dashboard statistics, events, gallery,
document upload, reports, account settings beyond the person record.
Pagination is not supported by any endpoint. The nearest existing features are
the member counts per generation and the printable Vanshavali.

## Photographs

A member's `photoUrl` is the path of their photo on the server (`/api/people/:id/photo?v=...`), or empty. Members with a photo display it in avatars and Vanshavali PDFs via `PhotoCache` (`GET /api/people/:id/photo`), and editable members can upload, crop, replace, or remove photos (`POST/DELETE /api/people/:id/photo`). Members without a photo are shown by their initials.

## Lines in the family tree

On phones every line stands for a recorded link. A generation is connected
directly to the next one only when all children there share the same parents.
Otherwise the couple shows its number of children, and the children are grouped
under "Children of …". The grouping is in `lib/widgets/family_sections.dart`.

## Permissions

The backend has no user roles. Access depends on membership (`none`, `pending`,
`approved`) and, per person, on the `canEdit` and `canDelete` values it returns.
The app chooses the first screen from the former and hides the Edit and Delete
buttons according to the latter.

## Pictures in `assets/images`

`accgenea_logo.png` (drawn by `AppLogo`, without its cream corners),
`login_background`, `family_illustration` (empty tree only),
the leaves, gender, calendar, location, heart, crown, filter, title and
navigation pictures are used through `lib/widgets/brand_art.dart`.

- `Tree.png`, the earlier logo, is no longer used. It, `botanical_decoration.png`
  and `illustration..png` have a checkerboard painted in instead of transparency.
- The chips, tags and `you_badge.png` contain fixed text such as "All (9)" or
  "Father", so the app draws these itself with the real values.
