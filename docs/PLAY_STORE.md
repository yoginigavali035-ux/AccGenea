# Publishing AccGenea on Google Play

Package name: **`com.acczite.accgenea`** (permanent after the first upload).

## Build the upload file

1. Use Flutter 3.50.4 (this app needs Dart 3.13.4 or later).
2. `android/key.properties` and `android/accgenea-release.jks` must be present. They are not in
   git: copy them from the private key backup. Without them the build warns that it
   uses the debug key, and Play rejects the file.
3. Raise the number after `+` in `pubspec.yaml` for every upload.
4. Run `flutter build appbundle --release` and upload
   `build/app/outputs/bundle/release/app-release.aab`.

## Before sending for review

- **Privacy policy:** `https://acczite.in/privacy-policy` is a general policy. Check and publish
  `store_assets/play/privacy-policy-draft.html` as an AccGenea policy, then use its
  address in Play Console and in `lib/widgets/account_policy_links.dart`.
- **Account deletion:** the web page given to Play must name AccGenea and its deletion steps.
  Add it to `https://acczite.in/account-deletion`. The server has no deletion endpoint, so
  someone must handle the emails sent to support@bizunite.in.
- **Reviewer login:** give a working email and password for an account that already has a tree.
  Reviewers cannot receive the sign-up code.
- **New personal developer accounts** may need a closed test before production; Play Console shows this.

## Store listing

Texts are in `store_assets/play/listing_text`, images in `store_assets/play`
(see `store_assets/README.md`). Suggested category: Lifestyle. Contact: support@bizunite.in.

## App content answers

Check these against the server before submitting.

| Form | Answer |
|---|---|
| App access | Login required; give the reviewer login |
| Ads | No |
| Target audience | 18 and over |
| Content rating | No violence, sexual content, gambling or drugs. Users can share family records and photos with approved members. |
| Government, financial, health, news | No |
| Account deletion | Account menu → Delete account, and the web page above |

### Data safety

Encrypted in transit: yes. Deletion can be requested: yes. Everything below is
**collected, not shared**, for app functionality and account management.

| Data | Required? |
|---|---|
| Name, email address | Yes |
| User IDs | Yes |
| Phone number, address | Optional |
| Other personal info: date of birth, gender, family relationships, kul, gotra | Optional |
| Photos | Optional |
| Other user-generated content: notes | Optional |

Precise or approximate device location is not collected: places are typed in. The app has no
analytics, advertising or crash-reporting SDK.
