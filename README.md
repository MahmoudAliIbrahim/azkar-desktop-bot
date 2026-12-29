# أذكار

A small, offline macOS desktop companion that displays an Arabic dhikr every five minutes.

<img src="docs/demo.gif" width="332" alt="The companion shows a dhikr, then opens the morning adhkar session, scrolls through Ayat al-Kursi, counts repetitions and finishes">

*A shortened morning session.*

## Install or update

Run `./install.sh` from the project folder. The installer uses the current build or rebuilds it if missing or outdated. It verifies the signature before replacing the app in `~/Applications`. It stops any running copy of Azkar and launches the installed version automatically.

## Run

Double-click `Azkar.app`. To rebuild it, run:

```sh
cd ~/azkar-desktop-bot
bash build.sh
open Azkar.app
```

The little companion floats above other windows across macOS workspaces, including full-screen spaces. Drag it to move it; its position is saved. Its speech bubble appears every five minutes by default and disappears after 30 seconds. Tap **تم** or **×** to dismiss it sooner, or click the companion to open it again. Hover over the companion and click the **×** on its corner to quit Azkar. The pause/play button pauses reminders or starts a fresh interval, and **ذكر آخر** shows the next dhikr. The clock button snoozes the next reminder. The companion respects macOS Reduce Motion.

Use the crescent in the menu bar to open **الإعدادات…**, pause, snooze, or quit. Settings are saved locally:

- Choose any reminder interval from 1–1,440 minutes and popup duration from 5–300 seconds, then click **حفظ الأوقات**. Changing the interval starts a fresh interval.
- Open **المظهر** for a live preview, five color presets, custom color, opacity (30–100%), size and corner placement.
- Open **كل الأذكار** to add personal reminders with an optional source. Use the menu beside an entry to edit or delete it. Long personal reminders scroll inside the bubble.
- Star entries in the bubble or library and browse them under **المفضلة**. All entries remain in the reminder rotation.
- Choose a system sound and volume, or turn sound off.
- Choose a snooze duration of 5, 10, 15, or 30 minutes. Snoozing hides the bubble and delivers a reminder at the end, then resumes the normal interval. If snooze ends during quiet hours, that reminder is skipped.
- Enable quiet hours in 30-minute increments. Scheduled reminders are skipped during quiet hours, including across midnight; manually opening the bubble still works. Equal start and end times mean quiet all day.
- Optionally turn on **فتح أذكار عند تسجيل الدخول**. macOS may ask you to approve it under System Settings → General → Login Items & Extensions.

The bot blinks at random intervals unless Reduce Motion is enabled. It smiles briefly after **تم** and rests during quiet hours, pauses and snoozes. The speech bubble follows the system appearance.

Each built-in dhikr includes its Quran or hadith reference; the الصلاة على النبي entry cites the Quranic instruction rather than claiming its wording is a quotation.

The app must be running to remind you; reminders do not appear while your Mac is asleep or the app is closed. Startup at login is off until you enable it.

## Prayer times and daily routines

Open **الإعدادات → الصلاة والأوراد**, select a city and confirm the calculation method. Cairo and the Egyptian method are the defaults. Times are approximate, displayed in your Mac's time zone, and computed offline for the selected city center. Compare them with your local timetable. No location permission is needed.

- Enable prayer alerts to show a menu bar countdown and a bubble at each of the five prayers. Optionally add a 5- or 10-minute advance alert. Alerts use the existing sound setting.
- Enable morning and evening invitations separately. Choose 5, 15 or 30 minutes after Fajr and after Asr or Maghrib. Invitations can be deferred for ten minutes or skipped.
- Use **ابدأ الآن** to practice anytime. The morning session has 24 adhkar and the evening one 22, following [Hisn al-Muslim](https://www.hisnmuslim.com/api/ar/27.json) with morning or evening wording, repetition counts and a hadith reference for each. Longer texts scroll inside the bubble. Count each repetition or use **أتممت العدد** when you have already completed the set.
- Automatic alerts are off by default. Quiet hours, snooze, pause and active sessions suppress them. Missed alerts are not replayed. Keep Azkar running and your Mac awake.

Run `./test.sh` for model and schedule checks.

## Companion options

- Under **الإعدادات → تجربة الرفيق**, enable shuffle to see each built-in or personal entry once per cycle. Reading position and unfinished guided sessions resume after relaunch by default. Explicitly ending a session clears its position.
- Start **بدء التسبيح** from the crescent menu. Click the bot once per repetition, then choose **إنهاء** to return. The daily summary counts taps, completed routines and regular reminders marked **تم** separately. It keeps only today's totals locally. Turning the summary off clears them.
- Hover countdown uses the selected prayer city and works independently of prayer alerts. Hover for two seconds with the bubble closed to move the bot aside if avoidance is enabled. Hold Option to keep it still. It returns when the pointer clears its original area. Reduce Motion disables avoidance.
- Optional auto-hide uses macOS full-screen and presentation flags. A windowed video or presentation that does not set those flags may remain visible with the bot. No screen capture is used.
- Under **المظهر**, choose a kufi, Ramadan lantern or Eid stars. Adjust the wave and drag reactions, sleep indicator, sparkles, glass, color matching and transitions. Reduce Transparency uses a solid background.
- Under **الصلاة والأوراد**, enable Friday reminders for Surat Al-Kahf and blessings on the Prophet, or schedule the bedtime routine. They default to 10:00 Friday and 21:30 daily in the Mac's time zone and start disabled. The bedtime counts and closing supplication follow [Bukhari 5362](https://sunnah.com/bukhari:5362) and [Bukhari 6324](https://sunnah.com/bukhari:6324).
