# Yevqo Books — Yandex Books integration

## Current implementation

The launcher now contains a **Yandex Books** shortcut on the Home screen and in the Apps section. It opens the official website:

- https://books.yandex.ru/

This is intentionally a normal HTTPS link. It does not imitate the Yandex Books client, scrape the catalogue, collect credentials, or proxy account traffic.

## Kindle Touch limitations

Kindle Touch D01200 is an embedded Linux e-reader, not an Android device. The Android/iOS Yandex Books application cannot be installed as a Kindle application.

The stock Kindle browser is old. The current Yandex Books website may require browser features, TLS support, JavaScript, authentication flows, and media capabilities that the Kindle browser does not provide. Opening the link is not proof that online reading or audio playback works.

Subscription-protected books and audio must remain inside Yandex's supported service. Yevqo must not bypass DRM, extract protected content, or copy subscription downloads into the Kindle filesystem.

## Future supported paths

1. Keep the official website shortcut as a best-effort online entry point.
2. Test the link on the exact Kindle firmware and record whether the site loads, login works, and a title can be opened.
3. Separately support importing books the user owns and is permitted to transfer, in formats the Kindle firmware can read (for example, compatible DRM-free EPUB/FB2 conversion workflows where legally and technically appropriate).
4. Never label the integration as a native Yandex Books app unless an official compatible client exists and is verified.

Yandex's help documentation describes uploading EPUB and FB2 files to the user's Yandex Books library through its website/app. That is a Yandex-side personal-library feature; it does not establish that Kindle Touch can run the Yandex application or read protected subscription content offline.

## Acceptance checklist

- [x] Official website shortcut present in launcher prototype.
- [x] Shortcut works as a standard browser link in the prototype.
- [ ] Verify website navigation on Kindle Touch 5.3.7.3.
- [ ] Verify sign-in compatibility without storing credentials in Yevqo.
- [ ] Verify whether the service's reader works on the Kindle browser.
- [ ] Document a user-controlled DRM-free import path.
