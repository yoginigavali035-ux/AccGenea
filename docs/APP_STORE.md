# Publishing VanshVaat on the App Store

Bundle ID: **`com.acczite.accgenea`** (permanent after the first upload). Team: `GGPUNJM765`.

## Build and upload

1. Raise the number after `+` in `pubspec.yaml` for every upload.
2. Run `flutter build ipa --release`.
3. Upload `build/ios/ipa/*.ipa` with Xcode or Transporter. The app must already exist in
   App Store Connect.

Icons and launch logo come from `assets/images/vanshvaat_logo.png`:
`python3 store_assets/apple/make_icons.py`.

## App record

| Field | Value |
|---|---|
| Platform | iOS |
| Name | VanshVaat |
| Primary language | English (U.K.) |
| SKU | accgenea-ios |
| Category | Lifestyle |
| Privacy policy | https://genealogy.acczite.com/privacy-policy |
| Support email | support@bizunite.in |

**Subtitle** (max 30)

```text
Family tree and Vanshavali
```

**Keywords** (max 100)

```text
genealogy,ancestry,vanshavali,kul,gotra,relatives,generations,family history,lineage,kutumb,PDF
```

**Promotional text** (max 170)

```text
Build your family tree, record every generation and print your Vanshavali as a PDF. In 23 languages.
```

**Description**

```text
VanshVaat helps your family keep its history in one place. Build your family tree, record each generation and print your Vanshavali.

• Family tree: see every generation and how people are connected, in five layouts
• Member profiles: dates, places, kul, gotra, contact details and notes
• Add relatives: parents, spouse, brothers, sisters and children, with a check for people already added
• Vanshavali: a generation-wise record of your family
• PDF: save, share or print the Vanshavali in five layouts, in colour, greyscale or black and white
• Find people: search and filter by generation, gender and relationship
• Join your family: find your family's tree and ask to join; the request must be approved first
• 23 languages, including English, Hindi and Marathi (some menu text may appear in English)

An account is needed. You can create one in the app. You can delete your account in the app at any time.

Questions: support@bizunite.in
```

**Screenshots** (upload in number order; the people are made up)

- iPhone 6.9": `store_assets/apple/iphone_1320x2868/`
- iPad 13": `store_assets/apple/ipad_2064x2752/`

## TestFlight

**What to test**

```text
First iPhone and iPad version. Please sign in or create an account, open the family tree, add a relative with a photo, and save the Vanshavali as a PDF.
```

- Internal testers (people in the App Store Connect team) need no Apple review.
- External testers and public links need Beta App Review and a demo login that already has a tree.
  Reviewers cannot receive the sign-up code.
- Export compliance is answered in `Info.plist` (only standard HTTPS encryption).

## Before App Store review

- A demo login on the live server, in a made-up family tree.
- A public support page: `https://genealogy.acczite.com/support` does not exist yet.
- The privacy policy page calls the app "Roots & Branches". It should also name VanshVaat and
  mention photos and notes.
- App Privacy answers: name, email, phone, address, photos, user ID and other data (dates of
  birth, gender, family relationships, notes). Linked to the user, for app functionality, no tracking.
