# Changelog

All notable changes to this project are documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.1.0/), and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

When preparing a release, write the notes for the new version under a `## [x.y.z]` heading that matches the version in `pubspec.yaml`. The release workflow extracts that section automatically and appends GitHub's generated list of merged pull requests below it.

Releases prior to 0.13.0 are listed on the [GitHub releases page](https://github.com/nogringo/nostr-mail-client/releases).

## [Unreleased]

### Added

- Read an email beside the list it comes from on a window at least 1200 px wide: the reading pane button of the list toolbar keeps the list on the left and opens the email on the right, and the up and down arrow keys move from one email to the next. Requests, drafts and scheduled emails open as before.
- See where a search found each email: a search covers every folder, so each of its rows now names the folder holding the email, and picks out the words found in its subject and preview.
- Choose whether the emails sent to your NIP-05 addresses reach you over Nostr or over SMTP, with Receive over Nostr in Settings > Messages. Nmail turns it on for every account that has not chosen yet, so Nostr Mail apps keep writing to you over Nostr.
- Copy an error: every error notification now has a copy button, and the text of the delivery status of a sent email can be selected.
- Paste without formatting: Cmd+Shift+V or Ctrl+Shift+V, or the new entry of the menu of the editor, pastes only the text, without its colors and fonts, in a message or a signature.
- Pick from more relays in the hosting settings: Nmail now recommends six DM relays, which take mail from anyone, hand it only to its recipient and delete it when they ask, seven inbox and outbox relays, which keep what they receive for more than a year, and five Blossom servers, which take encrypted files. A new account starts with three of each.

### Changed

- Show the badge of the requests waiting for your signer only once a request has waited two seconds, so a signer that approves on its own no longer makes it blink. Once shown, the badge stays until no request is left.
- Show the tooltip over a sender or recipient name in the email list only when the name is cut short, so it no longer covers the subject to repeat a name already in full view.
- Give the search field the whole list toolbar when the reading pane is open: the refresh and reading pane buttons step aside until the search is closed, so the hint is no longer cut short.
- Show the macOS menu bar in the language of the app, without the items Nmail cannot carry out (Find, Spelling and Grammar, Transformations, etc.), and open the settings from it or with Cmd+comma.
- Find more community themes, and still find most of them when relay.ditto.pub is down: Nmail now also reads them from relay.dreamith.to and relay.nostr.net, and sends there the themes you share and report.
- Log in with a QR code through two relays made for remote signers, bunker.nmail.li and nrs.primal.net, instead of general-purpose ones. Sessions already open keep their relays.
- Find the name, picture and relays of more people: Nmail now looks them up on relay.ditto.pub and directory.yabu.me, which know almost everyone, instead of nostr-01.yakihonne.com and user.kindpag.es, which was sometimes slow to answer. Your own profile and relay list are published there too, and deleting an account asks them to erase it. Your relay list also goes to indexer.coracle.social, where Coracle and Flotilla look for it.

### Fixed

- Send to an email address over Nostr only when its owner turned on receiving over Nostr. Nmail switched to Nostr any address whose domain links it to a Nostr key (NIP-05), so someone whose NIP-05 address is also their regular mailbox got the email where they might never read it. Choose Send via Nostr on the recipient to send over Nostr anyway.
- Show the profile picture of a new account, and the background of a theme it shares, to everyone. Nmail linked them to blossom.nmail.li, the first server of its list, which refuses pictures. The list of a new account now starts with blossom.ditto.pub, which takes them.
- Show notifications in the colors of the theme: in dark mode, they were bright white cards over the dark interface.
- Show a profile picture, or the background of a shared theme, whose link stopped working: Nmail now looks for the same file on the other Blossom servers of its author, or on the recommended ones when the author has no list. When none has it, the avatar shows the initial instead of an empty circle.
- Publish the DM relays, Blossom servers and private relays of a new account. Most of the time they never left the device, so other apps could not tell where to write to the account. Opening Nmail on the device where an account was created now publishes the lists it is missing.
- Give a new account three working DM relays: one of the two Nmail recommended, auth.nostr1.com, has shut down, so mail arrived through relay.nmail.li alone. relay.nostrcheck.me and relay.nostr.net take its place. An account created before keeps the old relay until it is replaced in the DM relays of the hosting settings.
- Store the large emails of a new account on three servers instead of two: blossom.primal.net and blossom.yakihonne.com, two of the four Blossom servers Nmail recommended, take only media and refuse encrypted files. nostr.download takes their place. An account created before keeps them until they are replaced in the hosting settings.
- Send an edited relay list to the relays it adds, and keep it on screen: the previous list could come back until the relays returned the new one.
- Keep the line breaks of text pasted from a code editor or another app: lines nested in a block were joined into one.
- Carry out Undo, Redo, Cut, Copy, Paste and Select All when they are clicked in the Edit menu of the macOS menu bar: only their shortcuts worked.

## [0.22.0]

### Added

- Open an attached email inside Nmail, with its sender, recipients, date, body, source and attachments, and the emails attached inside it, as deep as they go. Its images and PDFs open in the usual viewers, and text files up to 1 MB in a preview. Proposed by @pirate-boop in #91.
- Share an attachment from its viewer, or from the menu that a long press or a right click on it opens, which also downloads the files Nmail cannot display. Sharing is not available on Linux and on the web.
- Choose how large an email may be for Nmail to download it on its own, in Settings > Messages > Automatic download: up to 100 MB from accepted senders and 1 MB from senders in Requests by default. From blocked senders, only small emails arrive. An email over the limit waits in the list, with its size and a button to download it.
- See the space Nmail takes on the device in Settings > Account > Storage, and free up space by removing the copies of attachments, which Nmail makes again from their email when you open them. Nmail also compacts its databases at startup when they hold a lot of free space.
- Pick the servers that receive the large emails sent to you, in the new Inbox Servers section of the Hosting settings. blossom-inbox.nmail.li is recommended there.
- List the languages you read in your profile, in order of preference.
- See the languages a Nostr recipient speaks under their address when their profile shares none with you.
- Show the app language on the profile of a new account, so people who write to you know which language to use. A switch at account creation leaves it out.
- Change the language from the onboarding and login screens, before logging in.
- Download Nmail for Android, Windows, macOS or Linux from the web app, with the "Get the app" button of the sidebar.
- Report a community theme from its menu, and its author too if you choose. Nmail then hides every version of that theme, its copies by others, and every theme of a reported author.
- Show the tiled backgrounds of community themes as a repeated pattern, in the app and in every preview, instead of one blurred enlargement. Sharing a tiled background keeps it tiled.

### Changed

- Log in with a browser extension, a signer app or Nostr Connect from screens that follow the theme and language of Nmail. The Nostr Connect window says when no signer connected instead of closing, and logging in to an account already added switches to it.
- Show the requests waiting for your signer as a badge with their count, in the sidebar on wide screens and in the top bar on phones, instead of a floating panel in English. Its menu says where to approve them and groups them by action.
- Mark the picked option with a check in the language, theme and other pickers of the settings.
- Open the PDF viewer at once, and say on the page when a PDF cannot be loaded, as the image viewer does.
- Keep the file cache in plain files rather than a database on Android, iOS and desktop. The first start moves the files still waiting to upload and those of scheduled emails, and the others download again when needed.
- Show the images of community themes only from authors you follow. The others stay hidden until you show one, or all of them at once from the line above the themes.
- Open the account menu as a sheet from the bottom of the screen on phones. Each account shows a short npub under its name, to tell apart accounts with the same name.
- Copy your email address from the header of the account menu, as in the drawer, instead of from a separate entry.
- Copy the npub of a theme's author from the "By" line of the theme page.
- Outline menus with a thin border instead of a shadow.

### Fixed

- Send attached emails so that other mail apps can open them. An attached .eml went out as unlabelled base64, and receivers got that text instead of the email. Reported by @pirate-boop in #92.
- Reopen a draft or a scheduled email with its attached email, not the files inside that email.
- Send attachments whose names hold accents or quotes with their names intact, and keep the line breaks of received text attachments not encoded in base64.
- Turn notifications on when Firebase cannot be reached, as when offline. The switch failed, and Nmail now subscribes the device once the network is back or the app reopens.
- Give the delivery details window the same background as the other windows.
- Close an open menu, the drawer or the selection on back, instead of leaving the page or the app. The send menu no longer loses the email being written.
- Mark an email read again when it is reopened after being marked unread.
- List a sent email in Sent without a refresh.
- Show the background image of community themes that do not give its media type.
- Keep the scrolled drawer below the status bar, and line up its address with the account name.
- Stretch the highlight of the selected row or folder with the list when it is pulled past its end.
- Remove the pale band behind the three-button navigation bar on Android 15 and later, seen when a dialog or the drawer dims the screen.

## [0.21.1]

### Fixed

- Send emails to regular email addresses again after a bridge changes its key. Every send failed with "Failed to send email", with no way out.

## [0.21.0]

### Added

- Confirm before an email goes out as public, since anyone can read it.
- Reorder your relays, file servers, and bridges by dragging them in the Hosting settings.
- Start new accounts with a private relay, which keeps their drafts.

### Changed

- Find "Schedule send" and the send modes in one menu, behind the arrow of the Send button, on phones too. It replaces the clock button and the long press on Send.
- Illustrate the onboarding with animated drawings that follow your theme. They stay still when the system asks to reduce motion.
- Tell new users that anyone can see their display name, and simplify the account creation and sync code screens.
- Title the compose screen "New message" on wide screens, and leave the title out on phones, where it was cut off.
- Show the discard button of the composer once there is something to discard.

### Fixed

- Use a send mode picked from the menu for that attempt only. After a failed send as public, the Send button sent the email as public again.
- Send emails through a bridge on the web when other relays are down. They could stay queued although the relay of the bridge was up.
- Show the whole number of selected emails on phones, where it read "1...".
- Stop highlighting a folder in the sidebar while composing.
- Keep the onboarding compact on wide screens.
- Ask remote signers for the permission to save your private relays, and no longer for one Nmail never uses.
- Remove a dead relay from the default ones.

## [0.20.0]

### Added

- Keep an unsent email as a draft, saved by itself when you leave the composer or switch to another app. The new Drafts folder lists your drafts to reopen or delete, on all your devices.
- Follow the delivery of the emails you send. The email list says when one is still sending, waiting for the network, or not delivered to some recipients, and the email lists the relays and Blossom servers of each recipient, with a button to try again. This covers the emails sent from this device from this version on.
- Send an email while offline, even to a recipient Nmail has not looked up yet. It leaves once the network is back, and Nmail tells you if that recipient turns out to list no relays. Scheduling an email still needs the network.
- Back up an account to a ZIP file and restore it, from Settings > Account > Backup.
- Export your emails as mbox files, one per folder, to import them into Thunderbird, Apple Mail, or another mail app.
- Step to the previous or next email from the email screen.
- Block screenshots and screen recording on Android, and hide Nmail in the recent apps, with a switch in the Messages settings. It is off by default. Proposed by @mptfire in #80.
- Show the Nmail logo on the web while the app loads.

### Changed

- Stop the send to a Nostr recipient who lists no relays to read emails from. Their address turns red and is named under its field. Emails no longer go to default relays where such a recipient may never look.
- Give Nmail a new logo on every platform.
- Save files with the save dialog of the system on desktop and iOS, and as a download on the web. "Download all" asks for a folder once on desktop and saves one zip on the web and iOS. A file whose name is taken gets a " (1)" suffix instead of replacing the existing one.
- Change your profile picture or theme background while offline: the upload waits for the network.
- Open an email from the list right away, without a loading spinner.
- Explain the requests mailbox when it is empty, and pull to refresh any empty mailbox.
- Use the usual word for Compose in French, German, Italian, and Portuguese, and call the French requests mailbox "À approuver".
- Let the installed web app turn to landscape.

### Fixed

- Clean the names of received attachments before showing or saving them. Right-to-left characters in a name could make an .exe file look like a .pdf. Proposed by @mptfire in #76.
- Accept an npub, nsec, ncryptsec, or Nostr link pasted in uppercase, as QR codes write them, and an npub whose first letter the keyboard capitalized.
- Open the email of a notification when another email is already open.
- Translate the texts still in English, such as the contact form errors and the Android notification channel, and show file sizes in the units of the language.
- Center the newsletters built with MJML, which sat on the left, without the extra space between their sections.
- Make the onboarding text readable in dark mode.
- Keep the background of list tiles under their text when a list stretches at the end of a scroll on Android.
- Show the icons of the installed web app, and the favicon without its white background.

## [0.19.1]

### Changed

- Fit the signature toolbar on phone screens, image button included, by dropping underline, strikethrough, and lists.

### Fixed

- Send emails between Nostr accounts on relays that ask for authentication, such as the default DM relays, where they stayed queued.
- Type and copy in the compose and signature editors on the web, and keep typing after using their formatting toolbar.
- Apply the menu of a selected email to the whole selection, and stop counting emails that left the list.
- Open the email menu with a long press on wide screens, where you pressed.
- Select an email on the web by clicking its avatar, instead of opening it.
- Hide the sync code on the login screen, with a button to show it.
- Write the reply and forward headers in the language of the app, with its date and time format.
- Give the columns of email tables the widths the email sets.
- Explain how to get a file picker back on Android when the device has none.
- Use the right singular or plural for the number of selected emails and downloaded files.
- Stop dimming the status and navigation bars behind full-screen forms, such as the signature, folder, and tag forms.
- Show the placeholders of the compose and signature editors at the size of the text, in the hint color of the theme.

## [0.19.0]

### Added

- Write several signatures, with images, and choose the one each of your addresses uses for new emails and for replies and forwards. A default signature covers the addresses without a choice of their own, and your signatures follow you on all your devices.
- Log in by pasting an nsec, an ncryptsec with its password, or a bunker URL in the same field. When the bunker asks for approval, open it from the login screen.
- Move an email to a folder or tag it from its menu in the email list.

### Changed

- Pick the sender from a menu on wide screens. The npub@nostr address now reads "Nostr only", since nobody can reply to it by email.
- Limit attachments to 25 MB per email. Files that would go over are left out, and a message names them.
- Follow a change of your DM, inbox and outbox, or private relays without logging in again.
- Reach the inbox sooner after logging in, especially when offline.
- Use Nmail on the web with a screen reader right away, without turning accessibility on first.

### Fixed

- Notify an email only once when it arrives while the mailbox syncs.
- Ask before leaving the profile editor with unsaved changes.
- Keep the selection bar inside the app bar when emails are selected.
- Hide the signer app login on the web, where it did nothing in Android browsers.
- Start Nmail on Windows, where it stopped with an error at launch.
- Use the window controls on the startup error screen on desktop.

## [0.18.0]

### Added

- Receive the emails of new senders in Requests, and those of blocked senders in Spam. Accept or block a sender from Requests, or block one from any email. A verdict moves all the emails of that sender at once, and follows you on all your devices. The inbox shows how many senders are waiting.
- Empty the spam in one tap from the banner at the top of Spam.
- Stay silent for an email routed to Spam, and notify a request only when its sender has nothing else waiting in Requests.
- Browse the themes shared by other Nostr users from the appearance settings, search them by name, filter them by color or background image, and apply one in a tap. Each theme has its own page and a link to share it.
- Share your current look as a community theme, marked NSFW if needed. The image of a sensitive theme stays hidden behind a warning until you show it.
- Mute the author of a community theme to hide all of their themes.
- Manage your private relays, which store private data such as drafts, from the hosting settings.
- Confirm before logging out, with what leaves the device and what stays on your relays.
- Ask for the device lock before copying the sync code, on Android, iOS, macOS, and Windows.
- Unlock the debug tools in a release build by tapping the Nmail tile in About seven times, and hide them again from their page.
- Install Nmail on Windows, with an installer or a zip from the releases page.
- Add a company, a job title, and notes to a contact. They are kept when you import or export it as a vCard.

### Changed

- Move the emails already in your inbox to Requests until you accept their sender. Accept all, in Requests, brings them back to the inbox at once.
- Reply from the address the email reached: an email received on one of your identities is answered from that identity.
- Write to an email address from the address the account menu copies, your first identity or your first bridge, instead of a guess based on your past emails. Reorder your identities in the settings to change it.

### Fixed

- Open long newsletters built from nested tables, which froze the app.
- Stop showing the title of an email as the first line of its body.
- Keep a cleared email signature empty, instead of bringing back the default one on the next launch.
- Write the default email signature in the language of the app.
- Fetch all your emails again when you log back in after a logout or a reset of the application, instead of leaving the mailbox empty.
- Close the progress dialog of a failed application reset and show the error, instead of spinning forever.
- Keep your folders from emptying on web while a tab still runs the previous version. That tab now reloads.
- Show the move and label actions of an open email as soon as it loads, and its read state right after you change it.
- Show in the hosting settings the period actually synced from each relay.
- Keep the last item of a list clear of the compose button on Android with three-button navigation.
- Keep the right-click menu of an email on screen on desktop.
- Keep the add button and the search field of the contacts sidebar from being cut off.

## [0.17.0]

### Added

- Sort your emails into your own folders and labels, from the drawer, the email actions, or a selection. A folder or label can fill itself with rules on the sender, the subject, or attachments, and takes a color from the palette or a custom one.
- Quote the original email below a reply or a forward, shown as it reads, instead of copying it into the editor. A forward brings along the images and attachments of the original. The quote of a reply starts folded and can be removed.
- Paste an image into the body of an email to insert it inline.
- Preview and rename the attachments of an email being written. Image attachments show a thumbnail and open in the image viewer, and a right-click or a long press on an attachment offers Rename and Remove.
- Cut, copy, paste, and select all from a right-click menu in the email editor on web.
- Select a run of emails with a shift-click, and select an email by tapping its avatar, in the inbox and the scheduled list.
- Choose the theme color when the dynamic theme is off: the system accent, a suggested color, or a custom one. Pick one of the nine Material palette styles whichever way the color is chosen.
- Open the links and email addresses of a plain-text email.
- Discover Nostr apps that accept your key on the identity page of the onboarding.
- Show an error screen with the details and a prefilled report when the app fails to start, instead of a blank page.
- Know when a newer version of Nmail is out: the menu and the settings show it, and the about page offers to update, or to reload on web.
- Show a FOSS chip next to the app name on the about page of the FOSS version.

### Changed

- Hide from relays which emails are read, archived, filed, or labeled, and when. Update Nmail on all your devices at once: older versions do not see these changes, nor the emails deleted from this version.
- Delete an email without its sender being able to tell.
- Keep a background picked from a file on web on the device, instead of uploading it to your media servers. A background pasted as a link is downloaded once instead of loaded from its host on every launch. Web keeps all your backgrounds in a gallery, like the other platforms.
- Store the backgrounds of every platform the same way. On Android, iOS, Linux, macOS, and Windows, backgrounds added from a file before this version are not kept: add them again from the appearance settings.
- Make the soft gradient the default background, shown first in the appearance settings. A background you already picked stays.
- Show people from your address book with their contact name and picture in the inbox, the email header, the scheduled list, and the recipients of an email being written.
- Put Restore first in the actions of an email in the trash, and Unarchive first in the archive.
- Rename the manual sync button to Refresh.
- Show the Nostr logo on the network page of the onboarding, and name Nostr in its text.
- Show the year of a scheduled date outside the current year, and allow scheduling up to five years ahead.
- Confirm a copied sync code on its button instead of with a toast.
- Stop using relay.damus.io by default, recommend blossom.ditto.pub as a media server, and connect QR code logins through relay.nmail.li and relay.primal.net.

### Fixed

- Keep the Bcc recipients of an email over 32 KB hidden from the other recipients.
- Show the subject and recipients of a scheduled email over 32 KB, which appeared empty, and open it for editing without a delay.
- Fit the attachments of an email on a phone screen: the header no longer overflows, and attachments sit side by side.
- Stop sending the name you gave a Nostr contact in your address book to the recipients of your emails. They are named after their public profile.
- Log in with Amber by QR code, which waited without ever connecting.
- Deliver public emails to the relays their recipients read from, instead of only when both accounts shared a relay.
- Keep a removed label removed when two devices had applied it before syncing.
- Keep the settings saved by a newer version or another app when saving yours.
- Show the inline images of an email, and apply its style rules.
- Lay out tables, and buttons built from tables, in an email as a browser does.
- Show recipient suggestions right away while writing, instead of waiting on relays.
- Copy the text of a plain-text email or of an email's source on web without the selection shifting by one character per line.
- Stop a pasted animated GIF background on web from raising an error on every frame.
- Open the local mail store when its creation had been interrupted, instead of failing on every launch.
- Launch the Linux AppImage and .deb packages, which failed to start.

## [0.16.0]

### Added

- Empty the trash in one tap from the banner at the top of the trash, which also shows how many emails it holds.
- Copy an image attachment from the image viewer with a right-click.
- Close the image viewer with Escape or by clicking outside the image.
- Choose how each recipient receives your email: tap a recipient while writing to send through SMTP or Nostr, move them to To, Cc or Bcc, or edit the address.
- Send through SMTP to a Nostr recipient whose Nostr address also receives email. The option names the address the email goes to.
- Copy the email address of your account from the drawer or the account menu.
- Show the account avatar in the scheduled emails on mobile, as in the inbox.
- Write a new email from the scheduled list on mobile, with the compose button of the inbox.

### Changed

- Confirm before permanently deleting the selected emails from the trash.
- Require a relay list to use the app. An account without one stays on the relay setup screen until the list is found or created, and can switch accounts, add one, or log out from the account menu there.
- Keep at least one relay in your relay list in the hosting settings.
- Show the date of an email on the sender's line in the inbox on mobile, which leaves the full width to the subject, the preview, and the attachments.
- Remove the location, capture date, and device details from photos and videos before they leave the app, whether attached to an email, set as your profile picture, or uploaded as a background on web. Their quality is unchanged.
- Edit your profile from the button under your name in the account menu. The accounts screen is reached from the settings.
- Show only the name of a Nostr person on their card, without their npub, which stays one tap away with Copy npub.
- Show where a scheduled email stands: awaiting confirmation while the scheduling service has not answered, scheduled once it accepts, sending once part of the recipients have it, and overdue when the send time has passed without a send.
- Explain a scheduled email that failed with the message from the scheduling service, in place of the preview of its body.
- Keep an email that is being sent from being edited, as the recipients already served would receive it a second time.
- Order a scheduled email on mobile like the inbox: the recipient and the send time on the first line, the subject under it.

### Fixed

- Show the body of an email in the inbox and scheduled lists as it reads, instead of its formatting marks, without the quoted reply or the signature.
- Send the plain-text version of an email as readable text, for the apps that show that version, instead of formatting marks.
- Give each sender their own avatar color when a service sends everyone's emails from a single address, such as GitHub notifications.
- Select and copy the subject of an open email.
- Keep the close button of the image and PDF viewers clear of the window buttons on macOS, and the download button off the edge of the screen.
- Zoom an image across the whole viewer instead of inside its original frame.
- Line up the attachments of an email in the inbox under its subject, with the same width on every row, and highlight them with the rest of the row on hover.
- Remove the empty line under the subject of an email without a preview in the inbox on mobile.
- Reply the way the email arrived: an email received through SMTP gets its reply through SMTP instead of Nostr, where the sender would never see it.
- Open a reply instantly, instead of waiting several seconds for its recipients to be looked up.
- Quote the replied email without escape characters, doubled or stray line breaks, or blank lines at its start and end.
- Keep the last email in the inbox clear of the compose button on mobile.
- Put the scrollbar of the accounts and identities lists at the edge of the screen.
- Remove a scheduled email from the list once it is sent or cancelled. A sent email is in Sent, a cancelled one is gone.

## [0.15.0]

### Added

- Use several accounts on the same device: add them from the account menu and switch in one tap, without signing out.
- Guide Android FOSS users to install a UnifiedPush distributor when none is available.
- Enable push notifications on web.
- Confirm before leaving the hosting or address settings with unsaved changes.
- Add background presets with light and dark variants, including animated waves and image backgrounds.
- Delete your account from the settings: your relays are asked to erase your messages.
- Show in the hosting settings when the device itself has no network, so it can be told apart from your relays being down.
- Tap the sender or a recipient of an email to open their card: write to them, open or add their contact, or copy their address. It replaces the add to contacts button in the email header.
- Find your relay list after sign-in when it is missing: look it up on a relay, a Nostr address, or an nprofile, or create a new one.
- Turn notifications on or off for each account.

### Changed

- Reorganize the settings into their own pages, with related settings grouped into cards.
- Improve the macOS DMG installer window with a custom background and icon layout for both app variants.
- Publish your profile and relay list to the relays that index them, so another app or a fresh device can find your account from your key alone.
- Publish your message relay and media server lists to your own relays only, since nothing reads them before your relay list has been found.
- Reconnect to your relays as soon as the device regains a network, and when the app returns to the foreground, instead of waiting out the retry delay.
- Show an email's source from the email actions, instead of a setting.
- Open mailboxes faster, and keep the inbox responsive while new messages sync.
- Remove the settings button from the mobile app bar. Settings stay in the drawer.

### Fixed

- Keep the container colors of a theme built from a wallpaper, which made cards and grouped rows blend into the background.
- Keep full-screen pages clear of the window controls on desktop.
- Restore window resizing from the window edges on macOS.
- Allow pasting into To, Cc, and Bcc recipient fields on Android.
- Allow adding and downloading email attachments on macOS.
- Keep the macOS app running when the last window is closed, matching native macOS behavior.
- Leave the relay setup screen on its own once the network is back, instead of waiting for a tap on Try again.
- Report that no relay could be reached right away when the device has no network, instead of waiting for the search to time out.
- Stop reporting a failure when saving your profile, which was in fact saved and published every time.
- Show a readable name for a Nostr sender without a profile, instead of their full `npub@nostr` address, in the email header and the inbox.
- Show the name and picture of people whose profile is only on their own relays.
- Read each list row as one item, and announce buttons as buttons, with a screen reader.
- Stop clipping recipient chips in compose at large text sizes.
- Keep attachment filenames on one line.

## [0.14.2]

### Fixed

- Fix macOS sign-in and account storage in signed release builds.

## [0.14.1]

### Fixed

- Fix Android release APK startup crash caused by the local notification icon resource being stripped during optimization.

## [0.14.0]

### Added

- Nmail is now available on macOS.
- Schedule emails for future delivery: pick a send time from compose and confirm with Send, then view, edit, or cancel queued emails in a new Scheduled mailbox.
- Push notifications.

### Changed

- Improve mobile email list hierarchy by showing the sender first, with a lighter treatment, followed by the subject and body preview.
- Remove the desktop account menu toast after copying the user's npub, since the menu closing already confirms the action.
- Show all sent-email recipients in email list tiles.

### Fixed

- Allow selecting a recipient from the autocomplete suggestions with a mouse click when composing.
- Auto-select a bridge sender when selecting an SMTP recipient from autocomplete.
- Allow returning to the selected mailbox from Compose on desktop.
- Make the compose Cc/From expander easier to discover on desktop.
- Use NDK's NIP-05 resolver for address book Nostr identifiers.
- Keep pending signer requests above Android's three-button navigation bar.

## [0.13.1]

### Fixed

- Restore NIP-55 signer app login support for apps like Amber, Aegis, and Primal.
- Stop repeatedly prompting signer apps to sign contacts after a contact is created.

## [0.13.0]

### Added

- Address book contacts.

### Changed

- Use the primary container color for the default background.

### Fixed

- Make email avatar colors deterministic.
